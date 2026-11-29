import 'package:flutter/material.dart';
import '../models/news_model.dart';

class BookmarkProvider extends ChangeNotifier {
  final List<NewsModel> _bookmarks = [];

  List<NewsModel> get bookmarks => List.unmodifiable(_bookmarks);

  bool isBookmarked(NewsModel news) {
    return _bookmarks.any((item) => item.url == news.url);
  }

  void toggleBookmark(NewsModel news) {
    if (isBookmarked(news)) {
      _bookmarks.removeWhere((item) => item.url == news.url);
    } else {
      _bookmarks.add(news);
    }

    notifyListeners();
  }

  void removeBookmark(NewsModel news) {
    _bookmarks.removeWhere((item) => item.url == news.url);
    notifyListeners();
  }
}