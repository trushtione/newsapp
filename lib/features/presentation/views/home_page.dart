import 'package:news_app/export.dart';
import 'package:http/http.dart' as http;

class Home_page extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<Home_page> {
  int _selectedIndex = 0;
  final PageController _pageController = PageController();
  final TextEditingController searchController = TextEditingController(); 

  List<dynamic> _trendingNews = [];
  List<dynamic> _latestNews = [];
  bool _isLoading = false;
  List<dynamic> newsArticles = [];
  List<dynamic> filteredNewsArticles = [];

  @override
  void initState() {
    super.initState();
    fetchNews();
  }

  Future<void> fetchNews() async {
    final apiKey = 'da2a7aea0ad0402a858f161a02d95372';
    final trendingUrl = 'https://newsapi.org/v2/top-headlines?country=us&apiKey=$apiKey';
    final latestUrl = 'https://newsapi.org/v2/top-headlines?country=us&category=business&apiKey=$apiKey';

    try {
      final trendingResponse = await http.get(Uri.parse(trendingUrl));
      final latestResponse = await http.get(Uri.parse(latestUrl));

      if (trendingResponse.statusCode == 200 && latestResponse.statusCode == 200) {
        setState(() {
            _trendingNews = json.decode(trendingResponse.body)['articles'];
            _latestNews = json.decode(latestResponse.body)['articles'];
            newsArticles = [..._trendingNews, ..._latestNews]; 
            filteredNewsArticles = newsArticles;  
            _isLoading = false;
});

      } else {
        throw Exception('Failed to load news');
      }
    } catch (e) {
      print('Error: $e');
      setState(() {
        _isLoading = false;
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
  void updateSearchQuery(String query) {
  if (query.isEmpty) {
    setState(() {
      filteredNewsArticles = newsArticles; 
    });
    return;
  }

  final filtered = newsArticles.where((article) {
    final title = article['title']?.toLowerCase() ?? '';
    return title.contains(query.toLowerCase());
  }).toList();

  setState(() {
    filteredNewsArticles = filtered;
  });
}


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: _selectedIndex != 0
          ? null
          : AppBar(
              backgroundColor: Colors.white,
              elevation: 0,
              title: Row(
                children: [
                  Image.asset(
                    'assets/kabar.png',
                    height: 30,
                  ),
                  Spacer(),
                  IconButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => Notification_Page(),
                        ),
                      );
                    },
                    icon: Image.asset(
                      'assets/notification_icon.png',
                      height: 50,
                    ),
                  ),
                ],
              ),
            ),
      body: PageView(
        controller: _pageController,
        onPageChanged: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        children: [
          _buildHomePage(),
          Explore_Page(),
          Bookmark_Page(),
          author_profile_page(),
        ],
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

  Widget _buildHomePage() {
    return Column(
      children: [
        CustomSearchBar(controller: searchController, onChanged: updateSearchQuery),



        // Padding(
        //   padding: const EdgeInsets.all(16.0),
        //   child: Row(
        //     children: [
        //       Expanded(
        //         child: TextField(
        //           decoration: InputDecoration(
        //             filled: true,
        //             fillColor: Colors.grey.shade200,
        //             hintText: "Search",
        //             prefixIcon: Icon(Icons.search, color: Colors.black),
        //             suffixIcon: IconButton(
        //               onPressed: () {},
        //               icon: Image.asset(
        //                 'assets/searchbar_icon.png',
        //                 height: 24,
        //               ),
        //             ),
        //             border: OutlineInputBorder(
        //               borderRadius: BorderRadius.circular(12),
        //               borderSide: BorderSide(color: Colors.grey),
        //             ),
        //           ),
        //         ),
        //       ),
        //     ],
        //   ),
        // ),
        Expanded(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildSectionHeader('Trending', () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => trending_news_page(),
                    ),
                  );
                }),
                _buildNewsList(filteredNewsArticles, false),  

                _buildSectionHeader('Latest', () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => Notification_Page(),
                    ),
                  );
                }),
                _buildNewsList(_latestNews, false),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSectionHeader(String title, VoidCallback onSeeAllPressed) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          TextButton(
            onPressed: onSeeAllPressed,
            child: Text('See all', style: TextStyle(color: Color(0xFF1877F2))),
          ),
        ],
      ),
    );
  }

  Widget _buildNewsList(List<dynamic> newsList, bool isTrending) {
    return SizedBox(
      height: isTrending ? 200 : 400,
      child: ListView.builder(
        scrollDirection: isTrending ? Axis.horizontal : Axis.vertical,
        itemCount: newsList.length,
        itemBuilder: (context, index) {
          final news = newsList[index];
          return Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Image.network(
                  news['urlToImage'] ?? 'https://via.placeholder.com/150',
                  height: 120,
                  width: 200,
                  fit: BoxFit.cover,
                ),
                SizedBox(height: 8),
                Text(
                  news['title'] ?? '',
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  news['source']['name'] ?? '',
                  style: TextStyle(fontSize: 12, color: Colors.grey),
                ),
              ],
            ),
          );
        },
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
