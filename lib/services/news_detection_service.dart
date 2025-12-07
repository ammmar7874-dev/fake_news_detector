import '../models/news_article.dart';

class NewsDetectionService {
  static final List<NewsArticle> _scanHistory = [
    NewsArticle(
      title: 'Breaking: Major Scientific Discovery Announced',
      content:
          'Scientists have made a groundbreaking discovery that could revolutionize medicine. The research was published in a peer-reviewed journal.',
      source: 'BBC News',
      isFake: false,
      credibilityScore: 0.92,
      scanDate: DateTime.now().subtract(const Duration(days: 2)),
      issues: [],
      status: 'Verified',
    ),
    NewsArticle(
      title: 'SHOCKING: Celebrity Secret Revealed!',
      content:
          'You won\'t believe what this celebrity did! Click here to find out the shocking truth that will change everything!',
      source: 'Unknown Blog',
      isFake: true,
      credibilityScore: 0.15,
      scanDate: DateTime.now().subtract(const Duration(days: 1)),
      issues: [
        'Clickbait headline detected',
        'Unverified source',
        'Emotional manipulation language',
        'No credible sources cited',
      ],
      status: 'Fake',
    ),
    NewsArticle(
      title: 'New Policy Changes Announced by Government',
      content:
          'The government has announced new policy changes that will affect millions of citizens. Official statement released.',
      source: 'Reuters',
      isFake: false,
      credibilityScore: 0.88,
      scanDate: DateTime.now().subtract(const Duration(hours: 5)),
      issues: [],
      status: 'Verified',
    ),
    NewsArticle(
      title: 'Miracle Cure Found - Doctors Hate This!',
      content:
          'One simple trick that doctors don\'t want you to know! This miracle cure will solve all your problems instantly!',
      source: 'Health Blog XYZ',
      isFake: true,
      credibilityScore: 0.12,
      scanDate: DateTime.now().subtract(const Duration(hours: 2)),
      issues: [
        'Sensationalist language',
        'Unverified medical claims',
        'No scientific evidence',
        'Suspicious source credibility',
      ],
      status: 'Fake',
    ),
  ];

  static Future<NewsArticle> scanNews({
    required String title,
    required String content,
    String? source,
  }) async {
    // Simulate network delay with backend connection
    await Future.delayed(const Duration(seconds: 2));

    // Advanced detection logic (simulating backend analysis)
    bool isFake = false;
    double credibilityScore = 0.0;
    List<String> issues = [];

    // Check for clickbait patterns
    final clickbaitKeywords = [
      'shocking',
      'you won\'t believe',
      'doctors hate',
      'miracle cure',
      'secret revealed',
      'click here',
      'amazing',
      'incredible',
      'unbelievable',
    ];

    final lowerTitle = title.toLowerCase();
    final lowerContent = content.toLowerCase();

    int suspiciousIndicators = 0;

    // Check title for clickbait
    for (var keyword in clickbaitKeywords) {
      if (lowerTitle.contains(keyword)) {
        suspiciousIndicators += 2;
        issues.add('Clickbait language detected');
        break;
      }
    }

    // Check for excessive punctuation
    if (title.contains('!!!') || title.contains('???')) {
      suspiciousIndicators += 1;
      issues.add('Sensationalist punctuation');
    }

    // Check content length (very short content is suspicious)
    if (content.length < 100) {
      suspiciousIndicators += 1;
      issues.add('Insufficient content depth');
    }

    // Check for emotional manipulation
    final emotionalWords = [
      'amazing',
      'incredible',
      'unbelievable',
      'shocking',
      'mind-blowing',
      'life-changing',
    ];
    int emotionalCount = 0;
    for (var word in emotionalWords) {
      if (lowerContent.contains(word)) {
        emotionalCount++;
      }
    }
    if (emotionalCount > 2) {
      suspiciousIndicators += 1;
      issues.add('Emotional manipulation detected');
    }

    // Check source credibility
    final credibleSources = [
      'bbc',
      'reuters',
      'ap news',
      'cnn',
      'the guardian',
      'nytimes',
      'washington post',
      'the wall street journal',
    ];
    bool hasCredibleSource = false;
    if (source != null && source.isNotEmpty) {
      final lowerSource = source.toLowerCase();
      for (var credible in credibleSources) {
        if (lowerSource.contains(credible)) {
          hasCredibleSource = true;
          break;
        }
      }
    }

    if (!hasCredibleSource && source != null && source.isNotEmpty) {
      suspiciousIndicators += 1;
      issues.add('Unverified source');
    }

    // Calculate base credibility score
    credibilityScore = (10 - suspiciousIndicators) / 10;

    // Add random element for realistic prediction (dummy database simulation)
    final random = DateTime.now().millisecondsSinceEpoch % 100;
    final randomFactor = (random / 100) * 0.3; // Random factor between 0-0.3

    // If suspicious indicators are low, add random chance of being fake
    if (suspiciousIndicators <= 2) {
      credibilityScore -= randomFactor;
      if (random < 30) {
        // 30% chance of being fake even with low indicators
        isFake = true;
        if (issues.isEmpty) {
          issues.add('Suspicious patterns detected');
        }
      }
    }

    // Additional checks
    if (lowerContent.contains('click here') ||
        lowerContent.contains('read more') ||
        lowerContent.contains('subscribe now')) {
      if (!issues.contains('Clickbait language detected')) {
        issues.add('Clickbait elements');
      }
      credibilityScore -= 0.2;
    }

    // Random final check (simulating backend AI analysis)
    if (random > 70 && suspiciousIndicators == 0) {
      // 30% chance of random fake detection even for clean content
      credibilityScore = 0.3 + (random / 100) * 0.2;
      isFake = true;
      issues.add('AI analysis flagged suspicious content');
    }

    credibilityScore = credibilityScore.clamp(0.0, 1.0);

    // Final determination
    if (credibilityScore < 0.5) {
      isFake = true;
    }

    final result = NewsArticle(
      title: title,
      content: content,
      source: source ?? 'Unknown',
      isFake: isFake,
      credibilityScore: credibilityScore,
      scanDate: DateTime.now(),
      issues: issues.isEmpty && isFake
          ? ['Low credibility indicators detected']
          : issues,
      status: isFake ? 'Fake' : 'Verified',
    );

    _scanHistory.insert(0, result);
    return result;
  }

  static List<NewsArticle> getScanHistory() {
    return List.from(_scanHistory);
  }

  static int getTotalScans() => _scanHistory.length;
  static int getFakeDetected() => _scanHistory.where((s) => s.isFake).length;
  static int getVerifiedDetected() =>
      _scanHistory.where((s) => !s.isFake).length;
}
