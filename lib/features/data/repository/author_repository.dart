import 'dart:convert';
import 'package:http/http.dart' as http;

class AuthorProfileRepository {
  final String newsApiUrl =
      'https://newsapi.org/v2/everything?q=tesla&from=2025-02-16&sortBy=publishedAt&apiKey=da2a7aea0ad0402a858f161a02d95372';
  final String recentApiUrl =
      'https://newsapi.org/v2/everything?q=apple&from=2025-03-15&to=2025-03-15&sortBy=popularity&apiKey=da2a7aea0ad0402a858f161a02d95372';

  Future<List<dynamic>> fetchNews(String apiUrl) async {
    try {
      final response = await http.get(Uri.parse(apiUrl));

      print("API Request to: $apiUrl");
      print("Response Status Code: ${response.statusCode}");

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);

        if (data.containsKey('message')) {
          print("API Error: ${data['message']}");
        }

        if (!data.containsKey('articles') || data['articles'] == null) {
          print("Error: 'articles' key missing or null in API response");
          return [];
        }

        List<dynamic> articles = data['articles'];

        for (int i = 0; i < articles.length && i < 5; i++) {
          print("Article ${i + 1} Image URL: ${articles[i]['urlToImage']}");
        }

        return articles;
      } else { 
        print("Failed to load news. Status Code: ${response.statusCode}");
        throw Exception('Failed to load news');
      }
    } catch (e) {
      print("Error fetching news: $e");
      throw Exception('Error fetching news');
    }
  }

  Future<List<dynamic>> fetchAuthorNews() => fetchNews(newsApiUrl);

  Future<List<dynamic>> fetchRecentNews() => fetchNews(recentApiUrl);
}
