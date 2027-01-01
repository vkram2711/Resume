import 'package:flutter/material.dart';
import 'package:resume/app_body.dart';
import 'package:resume/pages/project_details_page.dart';
import 'package:resume/routing/project_catalog.dart';

Route<dynamic> generateAppRoute(RouteSettings settings) {
  final uri = Uri.parse(settings.name ?? '/');
  final segments =
      uri.pathSegments.where((segment) => segment.isNotEmpty).toList();

  if (segments.length >= 2 && segments.first == 'projects') {
    final project = ProjectCatalog.find(segments[1]);
    if (project == null) {
      return _fadeRoute(settings, (_) => const UnknownProjectPage());
    }
    return _fadeRoute(
      settings,
      (context) => ProjectDetailsPage(
        project: project.title,
        decoration: projectDetailsDecoration(context),
      ),
    );
  }

  if (segments.length == 1 && segments.first == 'u') {
    return MaterialPageRoute<void>(
      settings: const RouteSettings(name: '/u'),
      builder: (_) => const AppBody(true),
    );
  }

  return MaterialPageRoute<void>(
    settings: const RouteSettings(name: '/'),
    builder: (_) => const AppBody(false),
  );
}

List<Route<dynamic>> generateInitialRoutes(String initialRoute) {
  return [generateAppRoute(RouteSettings(name: initialRoute))];
}

void leaveProjectPage(BuildContext context) {
  if (Navigator.of(context).canPop()) {
    Navigator.pop(context);
  } else {
    Navigator.pushReplacementNamed(context, '/');
  }
}

PageRouteBuilder<void> _fadeRoute(
  RouteSettings settings,
  WidgetBuilder builder,
) {
  return PageRouteBuilder<void>(
    settings: settings,
    transitionDuration: const Duration(milliseconds: 600),
    reverseTransitionDuration: const Duration(milliseconds: 400),
    pageBuilder: (context, animation, secondaryAnimation) => builder(context),
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      return FadeTransition(opacity: animation, child: child);
    },
  );
}

class UnknownProjectPage extends StatelessWidget {
  const UnknownProjectPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final accentColor = Colors.yellow[600]!;
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Project not found',
              style: TextStyle(
                color: accentColor,
                fontSize: 28,
                fontFamily: 'ProximaNova',
              ),
            ),
            const SizedBox(height: 24),
            TextButton(
              onPressed: () => leaveProjectPage(context),
              child: Text(
                'Back home',
                style: TextStyle(color: accentColor, fontSize: 18),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
