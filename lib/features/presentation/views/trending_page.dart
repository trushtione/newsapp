import 'package:news_app/export.dart';
import 'package:news_app/features/presentation/blocs/news/news_state.dart'
    as news_state;
import 'package:news_app/features/presentation/widgets/loading_indicator.dart';

class TrendingNewsPage extends StatelessWidget {
  const TrendingNewsPage({super.key});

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
                    context.read<NewsBloc>().add(FetchTrendingNews());
                    if (context.mounted) {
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
                      const Icon(Icons.refresh, size: 20),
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
      body: BlocBuilder<NewsBloc, news_state.NewsState>(
        builder: (context, state) {
          if (state is news_state.NewsLoading) {
            return const AppLoadingIndicator();
          } else if (state is news_state.NewsLoaded) {
            final trendingNews = state.filteredTrendingNews;
            if (trendingNews.isEmpty) {
              return Center(child: Text('No trending news available.'));
            }
            return RefreshIndicator(
              color: AppColors.primaryColor,
              backgroundColor: AppColors.backgroundColor,
              onRefresh: () async {
                context.read<NewsBloc>().add(FetchTrendingNews());
              },
              child: ListView.builder(
                itemCount: trendingNews.length,
                itemBuilder: (context, index) {
                  final article = trendingNews[index];
                  return AppPagePadding(
                    child: GestureDetector(
                      onTap: () async {
                        final result = await Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => NewsScreen(
                              article: article,
                            ),
                          ),
                        );
                        if (result != null &&
                            result is Map &&
                            (result['reported'] == true ||
                                result['report'] == true)) {
                          context.read<NewsBloc>().add(RemoveNewsArticle(
                                result['article'] as NewsArticle,
                                listType: NewsListType.trending,
                              ));
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                                content: Text(
                                    'News reported and removed from trending.')),
                          );
                        }
                      },
                      child: Card(
                        color: AppColors.backgroundColor,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(6)),
                        elevation: 3,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            if (article.urlToImage.isNotEmpty)
                              ClipRRect(
                                borderRadius: const BorderRadius.vertical(
                                    top: Radius.circular(12)),
                                child: Image.network(article.urlToImage,
                                    width: double.infinity,
                                    height: 200,
                                    fit: BoxFit.cover),
                              ),
                            Padding(
                              padding: const EdgeInsets.all(12),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(article.source.name,
                                      style: TextStyle(
                                          color: AppColors.subTextColor)),
                                  const SizedBox(height: 4),
                                  Text(article.title,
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
                                      Text(article.publishedAt.split('T')[0],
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
            );
          } else if (state is news_state.NewsError) {
            return Center(child: Text('Error: ${state.message}'));
          }
          return Center(child: Text('No trending news available.'));
        },
      ),
    );
  }
}
