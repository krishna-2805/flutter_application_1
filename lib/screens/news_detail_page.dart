import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

import '../models/news_model.dart';
import '../providers/bookmark_provider.dart';

class NewsDetailPage extends StatelessWidget {
  final NewsModel news;

  const NewsDetailPage({
    super.key,
    required this.news,
  });

  Future<void> openArticle() async {
    final uri = Uri.tryParse(news.url);

    if (uri == null ||
        !uri.hasScheme ||
        !(uri.scheme == 'https' || uri.scheme == 'http')) {
      return;
    }

    await launchUrl(
      uri,
      mode: LaunchMode.externalApplication,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('News Details'),
        actions: [
          Consumer<BookmarkProvider>(
            builder: (context, provider, _) {
              final saved = provider.isBookmarked(news);

              return IconButton(
                icon: Icon(
                  saved
                      ? Icons.bookmark
                      : Icons.bookmark_border,
                ),
                onPressed: () {
                  provider.toggleBookmark(news);
                },
              );
            },
          ),
        ],
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (news.imageUrl.isNotEmpty)
              ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.network(
                  news.imageUrl,
                  width: double.infinity,
                  height: 250,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(
                    height: 250,
                    color: Colors.grey.shade200,
                    child: const Icon(Icons.image, size: 60),
                  ),
                ),
              ),

            const SizedBox(height: 20),

            Text(
              news.source,
              style: const TextStyle(
                color: Color(0xFF1565C0),
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            Text(
              news.title,
              style: const TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 16),

            Text(
              news.description,
              style: const TextStyle(
                fontSize: 18,
                height: 1.6,
              ),
            ),

            const SizedBox(height: 24),

            Text(
              'Published: ${news.publishedAt}',
              style: const TextStyle(color: Colors.grey),
            ),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: openArticle,
                icon: const Icon(Icons.open_in_browser),
                label: const Text('Read Full Article'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}