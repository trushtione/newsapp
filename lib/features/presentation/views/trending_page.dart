import 'package:news_app/core/app_strings/app_strings.dart';
import 'package:news_app/export.dart';
import 'package:http/http.dart' as http;
import 'package:share_plus/share_plus.dart';

class TrendingNewsPage extends StatefulWidget {
  const TrendingNewsPage({super.key});

  @override
  State<TrendingNewsPage> createState() => _TrendingNewsPageState();
}

class _TrendingNewsPageState extends State<TrendingNewsPage> {
  final String apiUrl =
      "https://newsapi.org/v2/top-headlines?country=us&category=business&apiKey=da2a7aea0ad0402a858f161a02d95372";
  List articles = [];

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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: AppBar(
        backgroundColor: AppColors.backgroundColor,
        title: Text(AppStrings.trending,
            style: const TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
        leading: Padding(
          padding: const EdgeInsets.only(left: 16.0),
          child: IconButton(
            icon: Icon(Icons.arrow_back, color: AppColors.textColor),
            onPressed: () {
              Navigator.pop(context);
            },
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: PopupMenuButton<String>(
              icon: const Icon(Icons.more_vert, color: AppColors.textColor),
              onSelected: (value) async {
                switch (value) {
                  case 'refresh':
                    fetchNews();
                    break;
                  case 'share':
                    Share.share(AppStrings.shareMessage);
                    break;
                }
              },
              itemBuilder: (context) => [
                PopupMenuItem(
                  value: 'refresh',
                  child: Text(AppStrings.refreshNews),
                ),
                PopupMenuItem(
                  value: 'share',
                  child: Text(AppStrings.shareNews),
                ),
              ],
            ),
          ),
        ],
      ),
      body: articles.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
              onRefresh: fetchNews,
              child: ListView.builder(
                itemCount: articles.length,
                itemBuilder: (context, index) {
                  var article = articles[index];
                  return Padding(
                    padding: const EdgeInsets.fromLTRB(24, 24, 24, 8),
                    child: GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => NewsScreen(
                              article: NewsArticle.fromJson(article),
                            ),
                          ),
                        );
                      },
                      child: Card(
                        color: AppColors.backgroundColor,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(6)),
                        elevation: 3,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            if (article['urlToImage'] != null)
                              ClipRRect(
                                borderRadius: const BorderRadius.vertical(
                                    top: Radius.circular(12)),
                                child: Image.network(article['urlToImage'],
                                    width: double.infinity,
                                    height: 200,
                                    fit: BoxFit.cover),
                              ),
                            Padding(
                              padding: const EdgeInsets.all(12),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text("${article['source']['name']}",
                                      style: TextStyle(
                                          color: AppColors.subTextColor)),
                                  const SizedBox(height: 4),
                                  Text(article['title'] ?? '',
                                      style: const TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold)),
                                  const SizedBox(height: 8),
                                  Row(
                                    children: [
                                      const Icon(Icons.access_time,
                                          size: 16,
                                          color: AppColors.subTextColor),
                                      const SizedBox(width: 4),
                                      Text(
                                          article['publishedAt']
                                                  ?.split('T')[0] ??
                                              '',
                                          style: TextStyle(
                                              color: AppColors.subTextColor)),
                                    ],
                                  ),
                                ],
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
    );
  }
}
