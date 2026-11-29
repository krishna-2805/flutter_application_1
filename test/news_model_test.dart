import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application_1/models/news_model.dart';

void main() {
  test('NewsModel correctly parses JSON', () {
    final json = {
      'title': 'Flutter News',
      'description': 'Flutter development news',
      'urlToImage': 'https://example.com/image.jpg',
      'source': {'name': 'Test Source'},
      'url': 'https://example.com/article',
      'publishedAt': '2026-11-28',
      'category': 'technology',
    };

    final news = NewsModel.fromJson(json);

    expect(news.title, 'Flutter News');
    expect(news.description, 'Flutter development news');
    expect(news.source, 'Test Source');
    expect(news.category, 'technology');
  });

  test('Missing JSON values use defaults', () {
    final news = NewsModel.fromJson({});

    expect(news.title, 'No title available');
    expect(news.description, 'No description available');
    expect(news.source, 'Unknown source');
  });
}