/// Content model for the "AI Smart Health Monitoring System" FYP.
///
/// Kept as its own static data class (instead of being folded into
/// PortfolioData.fyp) so it can be dropped into the project without
/// touching PortfolioData.dart at all. If you'd rather merge this into
/// PortfolioData.fyp, copy the fields below into that map — the widgets
/// only read from FypDetailsData, so update the imports in that case.
import 'package:flutter/material.dart' show IconData, Icons;

/// An icon + title (+ optional description) item.
class FypIconItem {
  final IconData icon;
  final String title;
  final String desc;
  const FypIconItem(this.icon, this.title, [this.desc = '']);
}

class FypDetailsData {
  FypDetailsData._();

  // ── Identity ────────────────────────────────────────────────────────────
  static const String title = 'AI Smart Health Monitoring System';
  static const String badge = 'Final Year Project';
  static const String status = 'Completed';
  static const String year = '2025';
  static const String domain = 'Healthcare · AI';

  static const String cardDescription =
      'An AI-powered health monitoring platform that helps users track '
      'health data, understand their health metrics, and receive '
      'intelligent, personalized insights using AI and Retrieval-Augmented '
      'Generation.';

  static const String heroDescription =
      'An intelligent health monitoring system designed to collect, '
      'organize, analyze, and explain health information while providing '
      'AI-powered personalized insights.';

  // Set to null to hide the button.
  // Hidden while the repo is private. To show it again, use:
  // 'https://github.com/m-bilal-1/AI-Health-Monitoring-System'
  static const String? githubUrl = null;

  // Android APK download. Points at the newest GitHub Release asset, so
  // uploading a new release with the same file name updates it automatically.
  // Set to null to hide the button.
  static const String? apkUrl =
      'https://github.com/m-bilal-1/mbk_portfolio/releases/latest/download/AI-Smart-Health-Monitor.apk';

  // Download page (web/health/index.html) with screenshots, install steps
  // and the APK button. The portfolio's "Download App" buttons open this.
  static const String downloadPageUrl =
      'https://m-bilal-1.github.io/mbk_portfolio/health/';

  // ── Images ──────────────────────────────────────────────────────────────
  static const List<String> images = [
    'Assets/projects/AI Smart Health Monitor/1.png',
    'Assets/projects/AI Smart Health Monitor/2.png',
  ];

  // ── Tech chips shown on the card ───────────────────────────────────────
  static const List<String> techChips = [
    'Flutter',
    'Firebase',
    'MVVM',
    'Provider',
    'RAG',
    'AI Insights',
  ];

  // ── Project Overview ────────────────────────────────────────────────────
  static const List<Map<String, String>> overview = [
    {
      'label': 'Problem',
      'text':
      'People struggle to track and interpret scattered health data '
          '(vitals, activity, sleep) without a single, understandable view '
          'of what it actually means for them.',
    },
    {
      'label': 'Solution',
      'text':
      'A Flutter application that centralizes health metrics and uses '
          'an AI + RAG pipeline to turn raw data into clear, personalized, '
          'context-aware insights.',
    },
    {
      'label': 'Target Users',
      'text':
      'Individuals who want a simple way to track everyday health '
          'metrics and receive guidance grounded in trustworthy health '
          'information.',
    },
    {
      'label': 'Main Objective',
      'text':
      'Combine reliable data tracking with retrieval-augmented AI to '
          'deliver insights that are accurate, explainable, and genuinely '
          'useful — not just generic chatbot output.',
    },
  ];

  // ── Key Features (8) ────────────────────────────────────────────────────
  static const List<FypIconItem> features = [
    FypIconItem(Icons.favorite_border_rounded, 'Health Metrics',
        'Track blood pressure, blood sugar, temperature, BMI, heart rate and SpO₂ in one place.'),
    FypIconItem(Icons.water_drop_outlined, 'Water Tracking',
        'Log daily water intake and monitor hydration progress over time.'),
    FypIconItem(Icons.bedtime_outlined, 'Sleep Tracking',
        'Record and review sleep patterns to understand rest quality.'),
    FypIconItem(Icons.directions_run_rounded, 'Exercise Tracking',
        'Track activity and exercise sessions with useful summaries.'),
    FypIconItem(Icons.dashboard_outlined, 'Health Dashboard',
        'A centralized dashboard bringing all health information together.'),
    FypIconItem(Icons.auto_awesome_outlined, 'AI Health Insights',
        'AI analyzes available health data to surface understandable insights.'),
    FypIconItem(Icons.track_changes_rounded, 'Personalized Recommendations',
        "Recommendations generated from the user's own health history."),
    FypIconItem(Icons.insights_rounded, 'Health History',
        'Historical records so users can see how metrics change over time.'),
  ];

  // ── AI + RAG pipeline (user-facing) ─────────────────────────────────────
  static const String ragExplainer =
      'The application uses Retrieval-Augmented Generation (RAG) to '
      'retrieve relevant information from a trusted knowledge base before '
      'generating AI responses. This allows the system to provide more '
      'context-aware and useful health information instead of relying only '
      'on the model\'s internal knowledge.';

  static const List<String> ragPipeline = [
    'User Question',
    'Query Processing',
    'Embedding Generation',
    'Vector Database',
    'Relevant Document Retrieval',
    'Context + User Health Data',
    'LLM',
    'AI Health Response',
  ];

  static const List<String> ragBadges = [
    'RAG',
    'Embeddings',
    'Vector Database',
    'LLM',
    'Context Retrieval',
    'Semantic Search',
  ];

  // ── RAG architecture (system-facing) ────────────────────────────────────
  static const List<String> ragArchitecture = [
    'Health Knowledge Documents',
    'Text Chunking',
    'Embeddings',
    'Vector Database',
    'Similarity Search',
    'Retrieved Context',
    'User Query + Context',
    'LLM',
    'Personalized Response',
  ];

  // ── Technology stack, grouped ────────────────────────────────────────────
  static const Map<String, List<String>> techStack = {
    'Frontend': ['Flutter', 'Dart'],
    'Backend / Cloud': [
      'Firebase Authentication',
      'Cloud Firestore',
      'Firebase Storage',
    ],
    'Architecture': ['MVVM', 'Provider'],
    'AI': ['RAG', 'Embeddings', 'Vector Database', 'LLM'],
  };

  // ── App (MVVM) architecture ──────────────────────────────────────────────
  static const List<String> appArchitecture = [
    'UI / Views',
    'ViewModel',
    'Provider / State Management',
    'Repository / Services',
    'Firebase / AI / RAG',
  ];

  static const String appArchitectureNote =
      'MVVM keeps UI, business logic, and data/services cleanly separated, '
      'so views stay simple, state is predictable, and the AI/RAG layer can '
      'evolve independently of the UI.';

  // ── Challenges & Solutions ───────────────────────────────────────────────
  static const List<Map<String, String>> challenges = [
    {
      'title': 'Managing Complex Health Data',
      'solution':
      'Structured data models paired with Cloud Firestore for reliable, '
          'queryable storage.',
    },
    {
      'title': 'Maintaining Clean Architecture',
      'solution':
      'MVVM with Provider, keeping views, view-models and services '
          'clearly separated.',
    },
    {
      'title': 'AI Response Quality',
      'solution':
      'RAG-based context retrieval grounds AI answers in trusted health '
          'information instead of guesswork.',
    },
    {
      'title': 'Responsive UI',
      'solution':
      'Layouts built with LayoutBuilder, Wrap and Flexible for desktop, '
          'tablet and mobile from a single codebase.',
    },
    {
      'title': 'State Management',
      'solution':
      'Provider-based reactive state keeps the UI in sync with health '
          'data and AI responses.',
    },
  ];

  // ── Development timeline ─────────────────────────────────────────────────
  static const List<String> timeline = [
    'Research',
    'Requirement Analysis',
    'UI/UX Design',
    'Flutter Development',
    'Firebase Integration',
    'AI Integration',
    'RAG Implementation',
    'Testing',
    'Deployment',
  ];

  // ── Impact (qualitative, no invented numbers) ────────────────────────────
  static const List<FypIconItem> impact = [
    FypIconItem(Icons.auto_awesome_outlined, 'AI-Powered Insights'),
    FypIconItem(Icons.query_stats_rounded, 'Health Data Tracking'),
    FypIconItem(Icons.psychology_outlined, 'Personalized Context'),
    FypIconItem(Icons.cloud_outlined, 'Cloud-Based Storage'),
  ];

  // ── Disclaimer shown near the AI sections ────────────────────────────────
  static const String aiDisclaimer =
      'The AI layer is designed as an informational and decision-support '
      'feature — it does not provide medical diagnosis.';
}
