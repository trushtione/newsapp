import 'package:flutter/material.dart';
import 'package:news_app/features/presentation/views/search_by_author_page.dart';
import 'package:news_app/features/presentation/views/search_by_topics_page.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class search_by_news_page extends StatefulWidget {
  @override
  _SearchByNewsPageState createState() => _SearchByNewsPageState();
}

class _SearchByNewsPageState extends State<search_by_news_page> {
  List articles = [];
  List filteredArticles = [];
  String selectedTab = 'News';
  TextEditingController searchController = TextEditingController();
  int page = 1;
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    fetchNews();
  }

  Future<void> fetchNews() async {
    if (isLoading) return;
    setState(() {
      isLoading = true;
    });
    final url = 'https://newsapi.org/v2/top-headlines?sources=techcrunch&apiKey=da2a7aea0ad0402a858f161a02d95372';
    final response = await http.get(Uri.parse(url));
    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      setState(() {
        articles.addAll(data['articles'] ?? []);
        filteredArticles = List.from(articles);
        page++;
        isLoading = false;
      });
    }
  }

  void filterNews(String query) {
    setState(() {
      filteredArticles = articles.where((article) =>
        (article['title'] ?? '').toLowerCase().contains(query.toLowerCase())
      ).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(6),
            border: Border.all(color: Colors.grey),
          ),
          child: TextField(
            controller: searchController,
            onChanged: filterNews,
            decoration: InputDecoration(
              border: InputBorder.none,
              prefixIcon: Icon(Icons.search, color: Colors.grey),
              contentPadding: EdgeInsets.symmetric(vertical: 10, horizontal: 15),
            ),
          ),
        ),
      ),
      body: NotificationListener<ScrollNotification>(
        onNotification: (ScrollNotification scrollInfo) {
          if (scrollInfo.metrics.pixels == scrollInfo.metrics.maxScrollExtent) {
            fetchNews();
          }
          return false;
        },
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildTab('News', () => fetchNews()),
                  SizedBox(width: 20),
                  _buildTab('Topics', () => Navigator.push(context, MaterialPageRoute(builder: (context) => search_by_topics_page()))),
                  SizedBox(width: 20),
                  _buildTab('Author', () => Navigator.push(context, MaterialPageRoute(builder: (context) => search_by_author_page()))),
                ],
              ),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: filteredArticles.length + (isLoading ? 1 : 0),
                itemBuilder: (context, index) {
                  if (index == filteredArticles.length) {
                    return Center(child: CircularProgressIndicator());
                  }
                  final article = filteredArticles[index];
                  return ListTile(
                    leading: article['urlToImage'] != null
                        ? Image.network(article['urlToImage'], width: 50, height: 50, fit: BoxFit.cover)
                        : Container(width: 50, height: 50, color: Colors.grey),
                    title: Text(article['title'] ?? 'No Title', maxLines: 2, overflow: TextOverflow.ellipsis),
                    subtitle: Text(article['source']['name'] ?? 'Unknown Source'),
                    trailing: Icon(Icons.more_horiz),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTab(String label, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 16,
              fontWeight: selectedTab == label ? FontWeight.bold : FontWeight.normal,
              color: selectedTab == label ?  Color(0xFF1877F2) : Colors.black,
            ),
          ),
          if (selectedTab == label)
            Container(
              width: 30,
              height: 2,
              color: Color(0xFF1877F2),
            ),
        ],
      ),
    );
  }
}