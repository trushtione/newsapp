import 'package:shared_preferences/shared_preferences.dart';
import 'package:news_app/features/data/model/news_article_model.dart';
import 'dart:convert';

class BookmarkRepository {
  static const String _bookmarkKey = 'bookmarked_articles';

  Future<void> saveBookmarks(List<NewsArticle> articles) async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> bookmarksJson =
        articles.map((article) => jsonEncode(article.toJson())).toList();
    await prefs.setStringList(_bookmarkKey, bookmarksJson);
  }

  Future<List<NewsArticle>> loadBookmarks() async {
    final prefs = await SharedPreferences.getInstance();
    final List<String>? bookmarksJson = prefs.getStringList(_bookmarkKey);

    if (bookmarksJson == null) return [];

    return bookmarksJson.map((json) {
      final Map<String, dynamic> data = jsonDecode(json);
      return NewsArticle.fromJson(data);
    }).toList();
  }

  Future<void> clearBookmarks() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_bookmarkKey);
  }
}
