import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:resume/routing/app_routes.dart';
import 'package:resume/routing/project_catalog.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('every project slug matches its title and markdown file', () {
    final slugs = <String>{};
    for (final project in ProjectCatalog.all) {
      expect(slugs.add(project.slug), isTrue, reason: 'duplicate ${project.slug}');
      expect(ProjectCatalog.slugForTitle(project.title), project.slug);
      expect(
        File('assets/markdown/${project.slug}.md').existsSync(),
        isTrue,
        reason: 'missing markdown for ${project.slug}',
      );
    }
    expect(ProjectCatalog.find('Fresh Station')?.title, 'Fresh Station');
    expect(ProjectCatalog.find('FRESH_STATION')?.slug, 'fresh_station');
  });

  testWidgets('opening /projects/fresh_station shows that write-up',
      (tester) async {
    tester.view.physicalSize = const Size(1400, 1000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(MaterialApp(
      onGenerateRoute: generateAppRoute,
      onGenerateInitialRoutes: (_) => [
        generateAppRoute(const RouteSettings(name: '/projects/fresh_station')),
      ],
    ));
    await tester.pumpAndSettle();

    expect(find.text('Fresh Station'), findsOneWidget);
    expect(find.textContaining('Automated Indoor Gardening'), findsOneWidget);
    expect(
      ModalRoute.of(tester.element(find.text('Fresh Station')))?.settings.name,
      '/projects/fresh_station',
    );
  });

  testWidgets('an unknown project link explains that it is missing',
      (tester) async {
    tester.view.physicalSize = const Size(1400, 1000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(MaterialApp(
      onGenerateRoute: generateAppRoute,
      onGenerateInitialRoutes: (_) => [
        generateAppRoute(const RouteSettings(name: '/projects/not_a_project')),
      ],
    ));
    await tester.pumpAndSettle();

    expect(find.text('Project not found'), findsOneWidget);
  });

  testWidgets('back from a direct link replaces the page with home',
      (tester) async {
    tester.view.physicalSize = const Size(1400, 1000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(MaterialApp(
      onGenerateRoute: (settings) {
        final uri = Uri.parse(settings.name ?? '/');
        final segments =
            uri.pathSegments.where((segment) => segment.isNotEmpty).toList();
        if (segments.length >= 2 && segments.first == 'projects') {
          return generateAppRoute(settings);
        }
        return MaterialPageRoute<void>(
          settings: const RouteSettings(name: '/'),
          builder: (_) => const Text('home-stub'),
        );
      },
      onGenerateInitialRoutes: (_) => [
        generateAppRoute(const RouteSettings(name: '/projects/edgur')),
      ],
    ));
    await tester.pumpAndSettle();

    expect(find.text('Edgur'), findsOneWidget);
    await tester.tap(find.byIcon(Icons.arrow_back));
    await tester.pumpAndSettle();

    expect(find.text('home-stub'), findsOneWidget);
  });

  testWidgets('back from an in-app project link returns to the previous page',
      (tester) async {
    tester.view.physicalSize = const Size(1400, 1000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(MaterialApp(
      onGenerateRoute: (settings) {
        if (settings.name == '/') {
          return MaterialPageRoute<void>(
            settings: settings,
            builder: (context) => TextButton(
              onPressed: () =>
                  Navigator.pushNamed(context, '/projects/flatview'),
              child: const Text('open'),
            ),
          );
        }
        return generateAppRoute(settings);
      },
    ));
    await tester.pumpAndSettle();

    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();

    expect(find.text('Flatview'), findsOneWidget);
    expect(find.textContaining('underreported'), findsOneWidget);
    expect(
      ModalRoute.of(tester.element(find.text('Flatview')))?.settings.name,
      '/projects/flatview',
    );

    await tester.tap(find.byIcon(Icons.arrow_back));
    await tester.pumpAndSettle();

    expect(find.text('open'), findsOneWidget);
  });
}
