import 'package:news_app/features/data/model/news_article_model.dart';
import 'package:news_app/features/domain/repository/bookmark_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class BookmarkRepositoryImpl implements BookmarkRepository {
  final String _bookmarkKey = 'bookmarks';

  @override
  Future<List<NewsArticle>> fetchBookmarks() async {
    final prefs = await SharedPreferences.getInstance();
    final bookmarkJson = prefs.getString(_bookmarkKey);
    if (bookmarkJson != null) {
      final List<dynamic> bookmarkList = json.decode(bookmarkJson);
      return bookmarkList.map((json) => NewsArticle.fromJson(json)).toList();
    }
    return [];
  }

  @override
  Future<void> addBookmark(NewsArticle article) async {
    final bookmarks = await fetchBookmarks();
    bookmarks.add(article);
    await _saveBookmarks(bookmarks);
  }

  @override
  Future<void> removeBookmark(NewsArticle article) async {
    final bookmarks = await fetchBookmarks();
    bookmarks.removeWhere((item) => item.title == article.title);
    await _saveBookmarks(bookmarks);
  }

  Future<void> _saveBookmarks(List<NewsArticle> bookmarks) async {
    final prefs = await SharedPreferences.getInstance();
    final bookmarkJson = json.encode(bookmarks.map((article) => article.toJson()).toList());
    await prefs.setString(_bookmarkKey, bookmarkJson);
  }
}