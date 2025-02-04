import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:news_app/features/presentation/views/search_by_author_page.dart';
import 'package:news_app/features/presentation/views/search_by_news_page.dart';

class search_by_topics_page extends StatefulWidget {
  const search_by_topics_page({super.key});

  @override
  State<search_by_topics_page> createState() => _SearchByTopicsPageState();
}

class _SearchByTopicsPageState extends State<search_by_topics_page> {
  final TextEditingController _searchController = TextEditingController();
  List<Map<String, dynamic>> filteredTopics = [];
  final List<Map<String, dynamic>> topics = [
    {"title": "Health", "description": "View the latest health news...", "image": "assets/health.png"},
    {"title": "Technology", "description": "The latest tech news...", "image": "assets/technology.png"},
    {"title": "Art", "description": "The Art Newspaper...", "image": "assets/art.png"},
    {"title": "Politics", "description": "Opinion and analysis...", "image": "assets/politics.png"},
    {"title": "Sport", "description": "Sports news and live coverage...", "image": "assets/sport.png"},
    {"title": "Travel", "description": "The latest travel news...", "image": "assets/travel.png"},
    {"title": "Money", "description": "Breaking financial news...", "image": "assets/money.png"},
  ];

  Map<String, bool> savedStates = {};

  @override
  void initState() {
    super.initState();
    _loadSavedStates();
    filteredTopics = List.from(topics);
    _searchController.addListener(_filterTopics);
  }

  Future<void> _loadSavedStates() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      for (var topic in topics) {
        savedStates[topic["title"]] = prefs.getBool(topic["title"]) ?? false;
      }
    });
  }

  Future<void> toggleSave(String title) async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      savedStates[title] = !(savedStates[title] ?? false);
      prefs.setBool(title, savedStates[title]!);
    });
  }

  void _filterTopics() {
    String query = _searchController.text.toLowerCase();
    setState(() {
      filteredTopics = topics
          .where((topic) => topic["title"].toLowerCase().contains(query))
          .toList();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: TextField(
          controller: _searchController,
          decoration: InputDecoration(
            hintText: "Search topics...",
            prefixIcon: Icon(Icons.search),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(6)),
            contentPadding: EdgeInsets.symmetric(vertical: 10),
          ),
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                GestureDetector(
                  onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => search_by_news_page()));
                  },
                  child: Text("News", style: TextStyle(fontSize: 16, color: Colors.black)),
                ),
                SizedBox(width: 20),
                GestureDetector(
                  onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => search_by_topics_page()));
                  },
                  child: Text("Topics", style: TextStyle(fontSize: 16, color: Colors.black)),
                ),
                SizedBox(width: 20),
                GestureDetector(
                  onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => search_by_author_page()));
                  },
                  child: Text("Author", style: TextStyle(fontSize: 16, color: Colors.black)),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: filteredTopics.length,
              itemBuilder: (context, index) {
                String title = filteredTopics[index]["title"];
                return ListTile(
                  leading: Image.asset(filteredTopics[index]["image"], width: 70, height: 70, fit: BoxFit.cover),
                  title: Text(title, style: TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text(filteredTopics[index]["description"]),
                  trailing: ElevatedButton(
                    onPressed: () => toggleSave(title),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: savedStates[title] == true ? Color(0xFF1877F2) : Colors.white,
                      foregroundColor: savedStates[title] == true ? Colors.white : Colors.blue,
                      side: BorderSide(color: Color(0xFF1877F2)),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                    ),
                    child: Text(savedStates[title] == true ? "Saved" : "Save"),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
