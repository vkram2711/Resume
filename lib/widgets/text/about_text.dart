import 'package:flutter/material.dart';
import 'package:resume/resources/styles.dart';

class AboutText extends StatelessWidget {
  final double fontSize;

  const AboutText({Key? key, this.fontSize = 20}) : super(key: key);

  static const _paragraphs = [
    "I'm Vlad, an AI/Full-Stack Engineer with production experience shipping LLM pipelines, ML models, and full-stack products at startups. My focus is on AI and full-stack engineering — RAG architectures, LLM integrations, ML models,  and scalable web applications.",
    "Most recently, I was an ML/AI Engineer at PrivateJet.com, where I built an LLM-integrated XGBoost pricing model trained on 100k+ charter flight records (increasing warm leads by 20%) and evaluated 20 locally-hosted LLMs for sales automation. Before that, I worked as a Full-Stack / AI Engineer at Edgur (an early-stage edtech startup in Atlanta), and independently as a consultant on Upwork, completing 10+ backend, mobile, and AI projects across continents.",
    "Minerva University CS + Business graduate (May 2026) — a selective program (acceptance rate ~1.5%) with a global rotational model across 7 cities, including SF, Seoul, Berlin, Buenos Aires, Taipei, and Tokyo.",
    "Seeking full-time AI and software engineering roles. Authorized to work in the US: OPT, STEM OPT eligible (no sponsorship needed for 3 years).",
  ];

  @override
  Widget build(BuildContext context) {
    final style = primaryTextStyle(context, fontSize: fontSize);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: _paragraphs
          .map((p) => Padding(
                padding: EdgeInsets.only(bottom: fontSize * 0.7),
                child: Text(p, style: style, softWrap: true),
              ))
          .toList(),
    );
  }
}
