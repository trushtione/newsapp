import 'package:news_app/export.dart';

class LatestNewsPage extends StatefulWidget {
  final List<NewsArticle> latestNews;

  const LatestNewsPage({Key? key, required this.latestNews}) : super(key: key);

  @override
  _LatestNewsPageState createState() => _LatestNewsPageState();
}

class _LatestNewsPageState extends State<LatestNewsPage> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final List<String> categories = ['All', 'Sports', 'Politics', 'Business', 'Health', 'Travel', 'Science','tech','money'];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: categories.length, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  List<NewsArticle> _filterNews(String category) {
    if (category == 'All') return widget.latestNews;
    return widget.latestNews.where((article) => article.category == category).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
    appBar: AppBar(
      automaticallyImplyLeading: false,
      backgroundColor: AppColors.backgroundColor,
      centerTitle: false,
      title: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0), 
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Latest',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context); 
              },
              child: const Text(
                'See Less',
                style: TextStyle(
                  color: AppColors.textColor,
                ),
              ),
            ),
          ],
        ),
      ),
        bottom: TabBar(
          controller: _tabController,
          isScrollable: true,
          indicatorColor: AppColors.primaryColor,
          labelColor: AppColors.primaryColor,
          unselectedLabelColor: AppColors.darkGrey,
          tabs: categories.map((category) => Tab(text: category)).toList(),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: TabBarView(
          controller: _tabController,
          children: categories.map((category) {
            final filteredNews = _filterNews(category);
            return ListView.builder(
              padding: EdgeInsets.all(16.0),
              itemCount: filteredNews.length,
              itemBuilder: (context, index) {
                final article = filteredNews[index];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 16.0),
                  child: ListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text(article.title),
                    subtitle: Text(article.description ?? ''),
                    leading: article.urlToImage != null
                        ? SizedBox(
                            width: 100,
                            child: Image.network(
                              article.urlToImage,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return Icon(Icons.error);
                              },
                            ),
                          )
                        : null,
                  ),
                );
              },
            );
          }).toList(),
        ),
      ),
    );
  }
}
