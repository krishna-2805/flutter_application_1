import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application_1/models/news_model.dart';
import 'package:flutter_application_1/providers/bookmark_provider.dart';

void main() {
  late BookmarkProvider provider;
  late NewsModel news;

  setUp(() {
    provider = BookmarkProvider();

    news = NewsModel(
      title: 'Test News',
      description: 'Description',
      imageUrl: '',
      source: 'Test Source',
      url: 'https://example.com',
      publishedAt: '2026-11-28',
      category: 'technology',
    );
  });

  test('Bookmark is added', () {
    provider.toggleBookmark(news);

    expect(provider.bookmarks.length, 1);
    expect(provider.isBookmarked(news), true);
  });

  test('Bookmark is removed when toggled again', () {
    provider.toggleBookmark(news);
    provider.toggleBookmark(news);

    expect(provider.bookmarks.length, 0);
    expect(provider.isBookmarked(news), false);
  });

  test('Remove bookmark works', () {
    provider.toggleBookmark(news);
    provider.removeBookmark(news);

    expect(provider.bookmarks.isEmpty, true);
  });
}