
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/news_model.dart';

class NewsService {
  final String apiKey = 'YOUR_NEW_API_KEY';

  Future<List<NewsModel>> fetchNews({
    String category = 'general',
  }) async {
    try {
      final uri = Uri.https(
        'newsapi.org',
        '/v2/top-headlines',
        {
          'country': 'us',
          'category': category,
          'apiKey': apiKey,
        },
      );

      final response = await http
          .get(uri)
          .timeout(const Duration(seconds: 10));

      final data = jsonDecode(response.body);

      if (response.statusCode == 200 &&
          data['status'] == 'ok') {
        final articles = data['articles'] as List;

        if (articles.isNotEmpty) {
          return articles
              .map((item) => NewsModel.fromJson(item))
              .toList();
        }
      }
    } catch (e) {
      print('News API error: $e');
    }

    // Backup news for project demonstration
    return getSampleNews(category);
  }

  List<NewsModel> getSampleNews(String category) {
    final samples = [
      NewsModel(
        title: 'Latest Technology Updates',
        description:
            'Explore the latest developments in technology, innovation and digital transformation.',
        imageUrl: '',
        source: 'Tech News',
        url: 'https://www.bbc.com/news/technology',
        publishedAt: DateTime.now().toIso8601String(),
        category: 'technology',
      ),
      NewsModel(
        title: 'Business and Economy News',
        description:
            'Read updates about business, markets, companies and the global economy.',
        imageUrl: '',
        source: 'Business News',
        url: 'https://www.bbc.com/news/business',
        publishedAt: DateTime.now().toIso8601String(),
        category: 'business',
      ),
      NewsModel(
        title: 'Latest Sports Headlines',
        description:
            'Get updates about sports events, tournaments and international competitions.',
        imageUrl: '',
        source: 'Sports News',
        url: 'https://www.bbc.com/sport',
        publishedAt: DateTime.now().toIso8601String(),
        category: 'sports',
      ),
      NewsModel(
        title: 'Health and Medical Updates',
        description:
            'Discover health information, medical research and wellness developments.',
        imageUrl: '',
        source: 'Health News',
        url: 'https://www.who.int/news',
        publishedAt: DateTime.now().toIso8601String(),
        category: 'health',
      ),
      NewsModel(
        title: 'Science and Innovation',
        description:
            'Explore scientific discoveries, research and new innovations.',
        imageUrl: '',
        source: 'Science News',
        url: 'https://www.sciencenews.org/',
        publishedAt: DateTime.now().toIso8601String(),
        category: 'science',
      ),
      NewsModel(
        title: 'Entertainment Updates',
        description:
            'Read the latest entertainment, movies and celebrity updates.',
        imageUrl: '',
        source: 'Entertainment News',
        url: 'https://www.bbc.com/culture',
        publishedAt: DateTime.now().toIso8601String(),
        category: 'entertainment',
      ),
      NewsModel(
        title: 'Latest General News',
        description:
            'Stay informed with important headlines and current events from around the world.',
        imageUrl: '',
        source: 'Daily News',
        url: 'https://www.bbc.com/news',
        publishedAt: DateTime.now().toIso8601String(),
        category: 'general',
      ),
    ];

    if (category == 'general') {
      return samples;
    }

    return samples
        .where((news) => news.category == category)
        .toList();
  }
}
