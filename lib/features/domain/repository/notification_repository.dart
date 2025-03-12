import 'package:news_app/features/data/model/news_article_model.dart';

abstract class NotificationRepository {
  Future<List<NewsArticle>> fetchNotifications();
}