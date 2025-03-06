import 'package:http/http.dart' as http;
import 'package:news_app/features/data/model/news_article_model.dart';
import 'package:news_app/features/domain/repository/news_repository.dart';

class NewsRepositoryImpl implements NewsRepository {
  final String apiKey = 'da2a7aea0ad0402a858f161a02d95372';
  final String trendingUrl = 'https://newsapi.org/v2/top-headlines?country=us&apiKey=';
  final String latestUrl = 'https://newsapi.org/v2/top-headlines?country=us&category=business&apiKey=';

  @override
  Future<List<NewsArticle>> fetchTrendingNews() async {
    final response = await http.get(Uri.parse('$trendingUrl$apiKey'));

    if (response.statusCode == 200) {
      return NewsArticle.fromJsonList(response.body);
    } else {
      throw Exception('Failed to load trending news');
    }
  }

  @override
  Future<List<NewsArticle>> fetchLatestNews() async {
    final response = await http.get(Uri.parse('$latestUrl$apiKey'));

    if (response.statusCode == 200) {
      return NewsArticle.fromJsonList(response.body);
    } else {
      throw Exception('Failed to load latest news');
    }
  }
}