import 'package:news_app/features/data/model/news_article_model.dart';

abstract class NewsRepository {
  Future<List<NewsArticle>> fetchTrendingNews();
  Future<List<NewsArticle>> fetchLatestNews({String? category});
}