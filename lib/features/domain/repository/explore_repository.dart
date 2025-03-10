import 'package:news_app/features/data/model/news_article_model.dart';

abstract class ExploreRepository {
  Future<List<NewsArticle>> fetchTopic();
  Future<List<NewsArticle>> fetchPopularTopic();
}