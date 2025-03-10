import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:news_app/features/data/model/news_article_model.dart';
import 'package:news_app/features/domain/repository/explore_repository.dart';

class ExploreRepositoryImpl implements ExploreRepository {
  final String apiKey = 'da2a7aea0ad0402a858f161a02d95372';
  final String topicUrl =
      'https://newsapi.org/v2/everything?domains=wsj.com&apiKey=da2a7aea0ad0402a858f161a02d95372';
  final String popularTopicUrl =
      'https://newsapi.org/v2/top-headlines?country=us&category=business&apiKey=da2a7aea0ad0402a858f161a02d95372';

  @override
  Future<List<NewsArticle>> fetchTopic() async {
    try {
      print("Fetching topic news from: $topicUrl");

      final response = await http.get(Uri.parse(topicUrl));

      print("Response Status Code: ${response.statusCode}");

      if (response.statusCode == 200) {
        
        final data = json.decode(response.body);

        print("Raw API Response: $data");

        if (data['articles'] == null) {
          print("No articles found in response.");
          return [];
        }

        final List articles = data['articles'];
        print("Fetched ${articles.length} articles.");

        return articles.map((article) {
          print("Article Data: $article");
          return NewsArticle.fromJson(article);
        }).toList();
      } else {
        print("Error Response: ${response.body}");
        throw Exception(
            'Failed to load topic news - Status Code: ${response.statusCode}');
      }
    } catch (e) {
      print("Error fetching topic news: $e");
      throw Exception('Error fetching topic news: $e');
    }
  }

  @override
  Future<List<NewsArticle>> fetchPopularTopic() async {
    try {
      print("Fetching popular topic news from: $popularTopicUrl");

      final response = await http.get(Uri.parse(popularTopicUrl));

      print("Response Status Code: ${response.statusCode}");

      if (response.statusCode == 200) {
        final data = json.decode(response.body);

        print("Raw API Response: $data");

        if (data['articles'] == null) {
          print("No articles found in response.");
          return [];
        }

        final List articles = data['articles'];
        print("Fetched ${articles.length} articles.");

        return articles.map((article) {
          print("Article Data: $article");
          return NewsArticle.fromJson(article);
        }).toList();
      } else {
        print("Error Response: ${response.body}");
        throw Exception(
            'Failed to load popular topic news - Status Code: ${response.statusCode}');
      }
    } catch (e) {
      print("Error fetching popular topic news: $e");
      throw Exception('Error fetching popular topic news: $e');
    }
  }
}
