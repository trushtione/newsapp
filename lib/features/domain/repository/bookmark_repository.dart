import 'package:news_app/features/data/model/news_article_model.dart';

abstract class BookmarkRepository {
  Future<List<NewsArticle>> fetchBookmarks();
  Future<void> addBookmark(NewsArticle article);
  Future<void> removeBookmark(NewsArticle article);
}