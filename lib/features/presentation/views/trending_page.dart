import 'package:news_app/export.dart';
import 'package:http/http.dart' as http;
import 'package:news_app/features/presentation/widgets/loading_indicator.dart';

class TrendingNewsPage extends StatefulWidget {
  const TrendingNewsPage({super.key});

  @override
  State<TrendingNewsPage> createState() => _TrendingNewsPageState();
}

class _TrendingNewsPageState extends State<TrendingNewsPage> {
  final String apiUrl =
      "https://newsapi.org/v2/top-headlines?country=us&category=business&apiKey=da2a7aea0ad0402a858f161a02d95372";
  List articles = [];
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _loadNews();
  }

  Future<void> _loadNews() async {
    if (_isLoading) return;

    setState(() {
      _isLoading = true;
    });

    try {
      final response = await http.get(Uri.parse(apiUrl));
      if (mounted) {
        if (response.statusCode == 200) {
          setState(() {
            articles = json.decode(response.body)['articles'];
          });
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Failed to load news. Please try again.')),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: ${e.toString()}')),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: AppColors.backgroundColor,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: true,
        title: Text(AppStrings.trending,
            style: const TextStyle(fontWeight: FontWeight.bold)),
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
              offset: const Offset(0, 60),
              color: AppColors.backgroundColor,
              icon: const Icon(Icons.more_vert, color: AppColors.textColor),
              onSelected: (value) async {
                switch (value) {
                  case 'refresh':
                    await _loadNews();
                    if (mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                            content: Text('News refreshed successfully')),
                      );
                    }
                    break;
                  case 'share':
                    Share.share(AppStrings.shareMessage);
                    break;
                }
              },
              itemBuilder: (context) => [
                PopupMenuItem(
                  value: 'refresh',
                  child: Row(
                    children: [
                      _isLoading
                          ? const SizedBox(
                              width: 20,
                              height: 20,
                              child: AppLoadingIndicator(
                                size: 20,
                                strokeWidth: 2,
                              ),
                            )
                          : const Icon(Icons.refresh, size: 20),
                      const SizedBox(width: 12),
                      Text(AppStrings.refreshNews),
                    ],
                  ),
                ),
                PopupMenuItem(
                  value: 'share',
                  child: Row(
                    children: [
                      const Icon(Icons.share, size: 20),
                      const SizedBox(width: 12),
                      Text(AppStrings.shareNews),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      body: _isLoading && articles.isEmpty
          ? const AppLoadingIndicator()
          : RefreshIndicator(
              color: AppColors.primaryColor,
              backgroundColor: AppColors.backgroundColor,
              onRefresh: _loadNews,
              child: ListView.builder(
                itemCount: articles.length,
                itemBuilder: (context, index) {
                  var article = articles[index];
                  return AppPagePadding(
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
