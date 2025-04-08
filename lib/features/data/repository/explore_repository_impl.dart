import 'package:http/http.dart' as http;
import 'package:news_app/export.dart';


class ExploreRepositoryImpl implements ExploreRepository {
  final String apiKey = 'da2a7aea0ad0402a858f161a02d95372';
  final String popularTopicUrl =
      'https://newsapi.org/v2/top-headlines?country=us&category=business&apiKey=da2a7aea0ad0402a858f161a02d95372';
  @override
  List<Map<String, dynamic>> getTopics() {
    return [
      {
        "title": "Health",
        "description": "View the latest health news...",
        "image": "assets/health.png"
      },
      {
        "title": "Technology",
        "description": "The latest tech news...",
        "image": "assets/technology.png"
      },
      {
        "title": "Art",
        "description": "The Art Newspaper...",
        "image": "assets/art.png"
      },
      {
        "title": "Politics",
        "description": "Opinion and analysis...",
        "image": "assets/politics.png"
      },
      {
        "title": "Sport",
        "description": "Sports news and live coverage...",
        "image": "assets/sport.png"
      },
      {
        "title": "Travel",
        "description": "The latest travel news...",
        "image": "assets/travel.png"
      },
      {
        "title": "Money",
        "description": "Breaking financial news...",
        "image": "assets/money.png"
      },
    ];
  }
  
  @override
  Future<List<Map<String, dynamic>>> fetchTopic() async {
    try {
      print("Returning static topic list...");
      await Future.delayed(Duration(milliseconds: 300)); 
      return getTopics();
    } catch (e) {
      print("Error returning topics: $e");
      throw Exception("Failed to load topics.");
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
