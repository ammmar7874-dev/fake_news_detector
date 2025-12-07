class NewsArticle {
  final String title;
  final String content;
  final String source;
  final bool isFake;
  final double credibilityScore;
  final DateTime scanDate;
  final List<String> issues;
  final String status;
  final String? imageUrl;

  NewsArticle({
    required this.title,
    required this.content,
    required this.source,
    required this.isFake,
    required this.credibilityScore,
    required this.scanDate,
    required this.issues,
    required this.status,
    this.imageUrl,
  });
}

