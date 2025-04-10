import 'package:news_app/features/domain/repository/notification_repository.dart';
import 'package:http/http.dart' as http;
import 'package:news_app/export.dart';

class NotificationRepositoryImpl implements NotificationRepository {
  @override
  Future<List<NewsArticle>> fetchNotifications() async {
    const String apiUrl =
        "https://newsapi.org/v2/top-headlines?country=us&category=business&apiKey=da2a7aea0ad0402a858f161a02d95372";

    final response = await http.get(Uri.parse(apiUrl));

    if (response.statusCode == 200) {
      final List<dynamic> data = json.decode(response.body)['articles'];
      return data.map((json) => NewsArticle.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load notifications');
    }
  }
}