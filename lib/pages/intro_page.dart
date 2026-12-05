import 'package:flutter/material.dart';
import 'package:resume/widgets/social_links.dart';
import 'package:resume/widgets/text/accent_text.dart';
import 'package:resume/widgets/text/primary_text.dart';
import 'package:resume/widgets/text/secondary_header_text.dart';

class IntroPage extends StatelessWidget {
  const IntroPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Flexible(
          flex: 3,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              AccentText('Hi, my name is'),
              SecondaryHeaderText('Vlad Kramarenko', fontSize: 64),
              //PrimaryText(
              //  'I write code',
              //  fontSize: 48,
              //),
              Padding(
                padding: EdgeInsets.only(top: 12),
                child: PrimaryText(
                    'AI and Software Engineer with production experience building ML models, LLM applications, AI agents, backend systems, and'
                'mobile products for startups. Comfortable owning projects end-to-end across APIs, databases, and cloud infrastructure. \n'
                'Minerva University CS+Business graduate (May 2026), based in San Francisco. Seeking full-time AI and software engineering roles.'),
              ),
              Padding(
                padding: EdgeInsets.only(top: 24),
                child: SocialLinks(),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
