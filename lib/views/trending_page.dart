import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';


class trending_news_page extends StatefulWidget {
  const trending_news_page ({super.key});

  @override
  State<trending_news_page > createState() => _TrendingNewsPageState();
}

class _TrendingNewsPageState extends State<trending_news_page > {
  final String apiUrl = "https://newsapi.org/v2/top-headlines?country=us&category=business&apiKey=da2a7aea0ad0402a858f161a02d95372";
  List articles = [];
  int _selectedIndex = 0;
  final PageController _pageController = PageController();

  @override
  void initState() {
    super.initState();
    fetchNews();
  }

  Future<void> fetchNews() async {
    final response = await http.get(Uri.parse(apiUrl));
    if (response.statusCode == 200) {
      setState(() {
        articles = json.decode(response.body)['articles'];
      });
    }
  }
  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
    _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Text("Trending", style: TextStyle(fontWeight: FontWeight.bold)),
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        actions: [IconButton(icon: const Icon(Icons.more_vert, color: Colors.black), onPressed: () {
          // Navigator.pop(context);
        })],
      ),
      body: articles.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: articles.length,
              itemBuilder: (context, index) {
                var article = articles[index];
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: Card(
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    elevation: 3,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (article['urlToImage'] != null)
                          ClipRRect(
                            borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                            child: Image.network(article['urlToImage'], width: double.infinity, height: 200, fit: BoxFit.cover),
                          ),
                        Padding(
                          padding: const EdgeInsets.all(12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("${article['source']['name']}", style: TextStyle(color: Colors.grey.shade600)),
                              const SizedBox(height: 4),
                              Text(article['title'] ?? '',
                                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                              const SizedBox(height: 8),
                              Row(
                                children: [
                                  const Icon(Icons.access_time, size: 16, color: Colors.grey),
                                  const SizedBox(width: 4),
                                  Text(article['publishedAt']?.split('T')[0] ?? '',
                                      style: TextStyle(color: Colors.grey.shade600)),
                                ],
                              ),
                            ],
                          ),
                        )
                      ],
                    ),
                  ),
                );
              },
            ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.white,
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        type: BottomNavigationBarType.fixed,
        items: [
          BottomNavigationBarItem(
            icon: _buildColoredIcon('assets/home.png', 0),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: _buildColoredIcon('assets/explore.png', 1),
            label: 'Explore',
          ),
          BottomNavigationBarItem(
            icon: _buildColoredIcon('assets/bookmark.png', 2),
            label: 'Bookmark',
          ),
          BottomNavigationBarItem(
            icon: _buildColoredIcon('assets/profile1.png', 3),
            label: 'Profile',
          ),
        ],
        selectedItemColor: Color(0xFF1877F2),
        unselectedItemColor: Colors.grey,
      ),
    );
  }
  Widget _buildColoredIcon(String assetPath, int index) {
    return Image.asset(
      assetPath,
      height: 24,
      color: _selectedIndex == index ? Color(0xFF1877F2) : Colors.grey,
    );
  }
}
