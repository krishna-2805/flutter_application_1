class NewsModel {
  final String title;
  final String description;
  final String imageUrl;
  final String source;
  final String url;
  final String publishedAt;
  final String category;

  NewsModel({
    required this.title,
    required this.description,
    required this.imageUrl,
    required this.source,
    required this.url,
    required this.publishedAt,
    required this.category,
  });

  factory NewsModel.fromJson(Map<String, dynamic> json) {
    return NewsModel(
      title: json['title'] ?? 'No title available',
      description: json['description'] ?? 'No description available',
      imageUrl: json['urlToImage'] ?? '',
      source: json['source']?['name'] ?? 'Unknown source',
      url: json['url'] ?? '',
      publishedAt: json['publishedAt'] ?? '',
      category: json['category'] ?? 'General',
    );
  }
}