import 'package:news_app/features/data/model/news_article_model.dart';

abstract class ExploreRepository {
  List<Map<String, dynamic>> getTopics();
  Future<List<NewsArticle>> fetchPopularTopic();
}