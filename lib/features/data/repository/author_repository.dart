import 'dart:convert';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:http/http.dart' as http;

class AuthorProfileRepository {
  final String newsApiUrl =
      'https://newsapi.org/v2/top-headlines?country=us&category=business&apiKey=da2a7aea0ad0402a858f161a02d95372';
  final String recentApiUrl =
      'https://newsapi.org/v2/top-headlines?sources=techcrunch&apiKey=da2a7aea0ad0402a858f161a02d95372';
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  Future<List<dynamic>> fetchNews(String apiUrl) async {
    try {
      print("Making API request to: $apiUrl");
      final response = await http.get(Uri.parse(apiUrl));
      
      print("Response Status Code: ${response.statusCode}");
      
      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);

        if (data.containsKey('message')) {
          print("API Error Message: ${data['message']}");
        }

        if (!data.containsKey('articles') || data['articles'] == null) {
          print("Error: 'articles' key is missing or null in API response");
          return [];
        }

        List<dynamic> articles = data['articles'];

        for (int i = 0; i < articles.length; i++) {
          if (articles[i]['urlToImage'] == null || articles[i]['urlToImage'].toString().isEmpty) {
            articles[i]['urlToImage'] = 'https://picsum.photos/400/300?random=$i';
          }
        }

        print("Fetched ${articles.length} articles");
        
        for (int i = 0; i < articles.length && i < 5; i++) {
          print("Article ${i + 1} Image URL: ${articles[i]['urlToImage']}");
        }

        return articles;
      } else {
        print("API request failed. Status Code: ${response.statusCode}, Body: ${response.body}");
        throw Exception('Failed to load news. Status Code: ${response.statusCode}');
      }
    } catch (e) {
      print("Error fetching news: $e");
      throw Exception('Error fetching news: $e');
    }
  }

  Future<List<dynamic>> fetchAuthorNews() async {
    try {
      return await fetchNews(newsApiUrl);
    } catch (e) {
      print('Error fetching author news: $e');
      return [];
    }
  }

  Future<List<dynamic>> fetchRecentNews() async {
    try {
      return await fetchNews(recentApiUrl);
    } catch (e) {
      print('Error fetching recent news: $e');
      return [];
    }
  }
  Future<Map<String, dynamic>> fetchAuthorData() async {
    try {
      final doc = await _firestore.collection('authors').doc('bbcnews').get();
      if (doc.exists) {
        return doc.data() ?? {};
      } else {
        print('Author document not found');
        return {};
      }
    } catch (e) {
      print('Error fetching author metadata: $e');
      return {};
    }
  }
}
