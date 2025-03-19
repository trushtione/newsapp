import 'dart:convert';
import 'package:http/http.dart' as http;

class SearchRepository {
  final List<Map<String, dynamic>> _authors = [
    {'name': 'BBC News', 'followers': '1.2M', 'imagePath': 'assets/bbc.png', 'following': true},
    {'name': 'CNN', 'followers': '959K', 'imagePath': 'assets/cnn.png', 'following': false},
    {'name': 'Vox', 'followers': '452K', 'imagePath': 'assets/vox.png', 'following': true},
    {'name': 'USA Today', 'followers': '325K', 'imagePath': 'assets/usa_today.png', 'following': true},
    {'name': 'CNBC', 'followers': '21K', 'imagePath': 'assets/cnbc.png', 'following': false},
    {'name': 'CNET', 'followers': '18K', 'imagePath': 'assets/cnet.png', 'following': false},
    {'name': 'MSN', 'followers': '15K', 'imagePath': 'assets/msn.png', 'following': false},
  ];

  Future<List<Map<String, dynamic>>> fetchAuthors() async {
    return Future.delayed(const Duration(seconds: 1), () => _authors);
  }

  Future<List<Map<String, dynamic>>> searchAuthors(String query) async {
    return Future.delayed(
        const Duration(milliseconds: 500),
        () => _authors.where((source) => source['name'].toLowerCase().contains(query.toLowerCase())).toList());
  }

  Future<List<dynamic>> fetchNews() async {
    final url =
        'https://newsapi.org/v2/top-headlines?sources=techcrunch&apiKey=da2a7aea0ad0402a858f161a02d95372';
    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      return data['articles'] ?? [];
    } else {
      throw Exception("Failed to fetch news");
    }
  }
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
}
