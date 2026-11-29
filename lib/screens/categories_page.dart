import 'package:flutter/material.dart';

import '../models/news_model.dart';
import '../services/news_service.dart';
import '../widgets/news_card.dart';

class CategoriesPage extends StatefulWidget {
  const CategoriesPage({super.key});

  @override
  State<CategoriesPage> createState() => _CategoriesPageState();
}

class _CategoriesPageState extends State<CategoriesPage> {
  final NewsService _service = NewsService();

  final List<String> categories = [
    'general',
    'business',
    'technology',
    'sports',
    'health',
    'science',
    'entertainment',
  ];

  String selectedCategory = 'general';
  List<NewsModel> news = [];
  bool loading = false;
  String? error;

  @override
  void initState() {
    super.initState();
    loadCategoryNews();
  }

  Future<void> loadCategoryNews() async {
    setState(() {
      loading = true;
      error = null;
    });

    try {
      final result = await _service.fetchNews(
        category: selectedCategory,
      );

      if (!mounted) return;

      setState(() {
        news = result;
        loading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        error = e.toString();
        loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Categories'),
      ),

      body: Column(
        children: [
          SizedBox(
            height: 60,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: categories.length,
              itemBuilder: (context, index) {
                final category = categories[index];

                return Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6,
                    vertical: 8,
                  ),
                  child: ChoiceChip(
                    label: Text(
                      category[0].toUpperCase() +
                          category.substring(1),
                    ),
                    selected: selectedCategory == category,
                    onSelected: (_) {
                      setState(() {
                        selectedCategory = category;
                      });
                      loadCategoryNews();
                    },
                  ),
                );
              },
            ),
          ),

          Expanded(
            child: loading
                ? const Center(
                    child: CircularProgressIndicator(),
                  )
                : error != null
                    ? Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(error!),
                            ElevatedButton(
                              onPressed: loadCategoryNews,
                              child: const Text('Retry'),
                            ),
                          ],
                        ),
                      )
                    : news.isEmpty
                        ? const Center(
                            child: Text('No news found'),
                          )
                        : RefreshIndicator(
                            onRefresh: loadCategoryNews,
                            child: ListView.builder(
                              itemCount: news.length,
                              itemBuilder: (context, index) {
                                return NewsCard(
                                  news: news[index],
                                );
                              },
                            ),
                          ),
          ),
        ],
      ),
    );
  }
}