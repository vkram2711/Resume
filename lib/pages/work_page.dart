import 'package:flutter/material.dart';
import 'package:resume/models/job_model.dart';
import 'package:resume/resources/styles.dart';
import 'package:resume/widgets/header.dart';
import 'package:resume/widgets/page_view/horizontal_tab_bar.dart';
import 'package:resume/widgets/page_view/vertical_tab_bar.dart';
import 'package:resume/widgets/inherited/resume_inherited.dart';
import 'package:resume/widgets/text/hyperlink.dart';
import 'package:resume/widgets/work_card.dart';

class WorkPage extends StatefulWidget {
  final int initialPageIndex;
  final ValueChanged<int>? onPageChanged;

  WorkPage({Key? key, this.initialPageIndex = 0, this.onPageChanged})
      : super(key: key);

  @override
  State<WorkPage> createState() => _WorkPageState();
}

class _WorkPageState extends State<WorkPage> {
  late PageController _pageController;
  late int _pageIndex;

  @override
  void initState() {
    super.initState();
    _pageIndex = widget.initialPageIndex;
    _pageController = PageController(initialPage: widget.initialPageIndex);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final List<JobModel> jobModels = [
      JobModel(
        mainImage: 'assets/jet.png',
        titleShort: 'PrivateJet.com',
        title: hyperlink(
            text: 'PrivateJet.com', link: 'https://privatejet.com/', context: context),
        position: 'Machine Learning / AI Engineer',
        description: [
          "Built an XGBoost pricing model on 100k+ charter flight records and integrated it into the AI sales agent, improving quote accuracy, speeding up sales turnaround, and increasing warm leads by 20%.",
          "Evaluated 20 open-source LLMs (1B–14B parameters) on consumer hardware to identify viable local models for sales automation, delivering an executive technical report comparing output quality, inference speed (tokens/sec), resource usage, and generation traceability — recommended google/gemma-3 and deepseek-r1-0528-qwen3.",
        ],
        timeInterval: 'May 2025 - Sep 2025',
        skills: ['XGBoost', 'Python', 'FastAPI', 'LLM'],
      ),
      JobModel(
        mainImage: 'assets/edgur_logo.jpeg',
        titleShort: 'Edgur',
        title: hyperlink(
            text: 'Edgur', link: 'https://edgur.com/', context: context),
        position: 'Full-stack Software Developer / AI Engineer',
        description: [
          'Architected AI discovery and playlist features, integrating Pinecone vector database to power semantic search, custom content recommendations, and topic-based AI playlist generation.',
          'Deployed local Whisper speech-to-text inference to generate automated audio transcripts, reducing third-party API dependency and feeding searchable text into the vector pipeline.',
          'Owned end-to-end user and platform systems across frontend and backend, implementing authentication, JWT/access token management, user profiles, billing, and admin dashboards.',
          'Refactored legacy backend architecture, eliminating technical debt and cutting total codebase size by 40%',
        ],
        timeInterval: 'May 2024 - Sep 2024',
        skills: ['Django', 'PostgreSQL', 'React', 'Pinecone', 'LLM'],
      ),
      JobModel(
        mainImage: 'assets/upwork_logo.jpeg',
        titleShort: 'Upwork',
        title: hyperlink(
            text: 'Upwork',
            link: 'http://upwork.com/freelancers/~01fde4bc85457f3469',
            context: context),
        position: 'Independent Software & Consultant (Backend/Mobile/AI)',
        description: [
          'Crypto Banking MVP — Built a Flutter mobile app with a Go backend, integrating Kraken and Circle APIs for up to 1,000 seamless daily USDC transactions with zero critical failures.',
          'Healthcare Support Chatbot — Designed and deployed a conversational support API for a Sweden-based clinic, automating triage for common patient queries and cutting manual support by 30%.',
          'AI Educational Assistant — Built a RAG-based chatbot for a Saudi Arabian edtech client, ingesting a knowledge base from text and video and deploying via Telegram; reduced lesson prep time by 25%.',
        ],
        timeInterval: 'Feb 2022 - Aug 2023',
        skills: ['Flutter', 'Go', 'Flask', 'Firebase', 'React', 'Langchain', 'LLM'],
      ),
      JobModel(
        mainImage: 'assets/dev_better_company_logo.jpeg',
        titleShort: 'Dev-Better',
        title: TextSpan(children: [
          hyperlink(
              text: 'Dev-Better',
              link: 'https://dev-better.com/',
              context: context),
          TextSpan(text: ', ', style: primaryTextStyle(context, fontSize: 36)),
          hyperlink(
              text: 'FitTrack',
              link: 'https://getfittrack.com/',
              context: context),
        ]),
        position: 'Flutter Developer',
        description: [
          'Led three developers building integration test infrastructure and developing a fitness app with over 800,000 global users, improving reliability by 15% and cutting onboarding from 1 week to 2 days. Delivered multiple user-facing features according to Figma design.',
        ],
        timeInterval: 'Jun 2021 - Nov 2021',
        skills: ['Flutter'],
      ),
      JobModel(
        mainImage: 'assets/ai_fresh.png',
        titleShort: 'Fresh Station',
        title: hyperlink(
            text: 'AI Fresh Station',
            link: 'https://drive.google.com/file/d/1gsBT_K1n_qIYcLob0cSxa1mpbCMNQSrz/view?usp=sharing',
            context: context),
        position: 'Co-Founder, Software Developer (Backend/Mobile)',
        description: [
          'Co-founded an IoT startup building an automated indoor gardening system; built a Flutter mobile app and Flask/SQL backend enabling real-time device control and data sync with 99.9% uptime.',
          'Won Gold (INTARG 2020), two silver medals (iCan, Warsaw Invention Show) across 3 international invention competitions (60+ countries, 475 participants).',
        ],
        timeInterval: 'Nov 2019 - Dec 2020',
        skills: ['Flutter', 'Flask', 'MySQL', 'Python'],
        links: const [
          JobLink(url: 'https://github.com/vkram2711/AI-Fresh-Station', icon: Icons.code, tooltip: 'GitHub'),
        ],
      ),
      JobModel(
        mainImage: 'assets/bond.png',
        titleShort: 'Bond Film',
        title: TextSpan(
          text: 'Bond Film Platform',
          style: accentTextStyle(context, fontSize: 36),
        ),
        position: 'Android Developer',
        description: [
          'In 3 months developed an Android app for a video publishing platform similar to YouTube, enabling seamless video uploads, playback, and user engagement features.',
          'Implemented video streaming, search, user authentication, and notification systems — providing a user-friendly interface for both creators and viewers.',
        ],
        timeInterval: 'Jun 2018 - Oct 2018',
        skills: ['Java', 'Android'],
      ),
    ];

    List<Widget> pageTabs = List.generate(
      jobModels.length,
          (index) =>
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ResumeInherited
                  .of(context)
                  .isWeb
                  ? RotatedBox(
                  quarterTurns: 1,
                  child: Text(
                    jobModels[index].titleShort,
                    style: const TextStyle(fontSize: 24),
                  ))
                  : Text(
                jobModels[index].titleShort,
                style: const TextStyle(fontSize: 24),
              )
            ],
          ),
    );

    if (ResumeInherited
        .of(context)
        .isWeb)
      pageTabs = pageTabs.reversed.toList();

    List<Widget> pages =
    List.generate(jobModels.length, (index) => WorkCard(jobModels[index]));

    if (ResumeInherited
        .of(context)
        .isWeb) {
      return Column(
        children: [
          const Header(
            accentText: '2. ',
            text: 'Work',
          ),
          Expanded(
            child: Row(
              children: [
                Flexible(
                    flex: 1,
                    fit: FlexFit.tight,
                    child: Column(
                      children: [
                        Flexible(flex: 1, child: Container()),
                        Flexible(
                          flex: 3,
                          child: VerticalTabBar(
                            pageTabs,
                            _pageController,
                            initialPageIndex: _pageIndex,
                            onPageChanged: (i) {
                setState(() => _pageIndex = i);
                widget.onPageChanged?.call(i);
              },
                          ),
                        ),
                        Flexible(flex: 1, child: Container())
                      ],
                    )),
                Flexible(
                  flex: 4,
                  child: PageView(
                      controller: _pageController,
                      physics: const NeverScrollableScrollPhysics(),
                      scrollDirection: Axis.vertical,
                      children: pages),
                ),
              ],
            ),
          ),
        ],
      );
    } else {
      return Column(
        children: [
          const Header(
            accentText: '3. ',
            text: 'Work',
          ),
          HorizontalTabBar(
            pageTabs,
            _pageController,
            initialPageIndex: _pageIndex,
            onPageChanged: (i) {
                setState(() => _pageIndex = i);
                widget.onPageChanged?.call(i);
              },
          ),
          Expanded(
            child: PageView(
                controller: _pageController,
                physics: const NeverScrollableScrollPhysics(),
                scrollDirection: Axis.horizontal,
                children: pages),
          ),
        ],
      );
    }
  }
}