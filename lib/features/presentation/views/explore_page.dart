import 'package:news_app/export.dart';
import 'package:http/http.dart' as http;

class ExplorePage extends StatefulWidget {
  @override
  _explorepagestate createState() => _explorepagestate();
}

class _explorepagestate extends State<ExplorePage> {
  int _selectedIndex = 0;
  final PageController _pageController = PageController();


  List<dynamic> _topic = [];
  List<dynamic> _populartopic = [];
  bool _isLoading = true;


  @override
  void initState() {
  super.initState();
  fetchNews();
  }

  Future<void> fetchNews() async {
    final apiKey = 'da2a7aea0ad0402a858f161a02d95372';
    final topicUrl = 'https://newsapi.org/v2/top-headlines?sources=techcrunch&apiKey=da2a7aea0ad0402a858f161a02d95372=$apiKey';
    final populartopicUrl = 'https://newsapi.org/v2/everything?q=apple&from=2025-01-23&to=2025-01-23&sortBy=popularity&apiKey=da2a7aea0ad0402a858f161a02d95372=$apiKey';

    try {
      final topicResponse = await http.get(Uri.parse(topicUrl));
      final populartopicResponse = await http.get(Uri.parse(populartopicUrl));

      if (topicResponse.statusCode == 200 && populartopicResponse.statusCode == 200) {
        setState(() {
          _topic = json.decode(topicResponse.body)['articles'];
          _populartopic = json.decode(populartopicResponse.body)['articles'];
          _isLoading = true;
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
  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: AppBar(
        backgroundColor: AppColors.backgroundColor,
        centerTitle: false,
        title: const Text(
          'Explore',
          style: TextStyle(
            color: AppColors.textColor,
            fontWeight: FontWeight.bold,
            fontSize: 30,
          ),
        ),
        
      ),
      body: SingleChildScrollView(
                    child: Column(
                      children: [
                        _buildSectionHeader('Topics', () {}),
                        _buildNewsList(_topic, false),
                        _buildSectionHeader('Popular Topics', () {}),
                        _buildNewsList(_populartopic, false),
                      ],
                    ),
                  ),
          );
  }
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
            child: Text('See all', style: TextStyle(color: AppColors.primaryColor)),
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
                  style: TextStyle(fontSize: 12, color: AppColors.subTextColor),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
