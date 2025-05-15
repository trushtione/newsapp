import 'package:news_app/export.dart';
import 'package:news_app/features/presentation/views/topics_page.dart';

class ExplorePage extends StatefulWidget {
  @override
  _ExplorePageState createState() => _ExplorePageState();
}

class _ExplorePageState extends State<ExplorePage> {
  final PageController _pageController = PageController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      try {
        final exploreBloc = BlocProvider.of<ExploreBloc>(context);
        exploreBloc.add(FetchExploreNews());
      } catch (e) {
        print('${AppStrings.errorAccessingExploreBloc}$e');
      }
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(50), 
        child: Padding(
          padding: const EdgeInsets.only(left: 8, top: 8), 
          child: AppBar(
            backgroundColor: AppColors.backgroundColor,
            automaticallyImplyLeading: false,
            centerTitle: false,
            title: const Text(
              AppStrings.explore,
              style: TextStyle(
                color: AppColors.textColor,
                fontWeight: FontWeight.bold,
                fontSize: 30,
              ),
            ),
          ),
        ),
      ),
      body: AppPagePadding(
        child: BlocBuilder<ExploreBloc, ExploreState>(
          builder: (context, state) {
            if (state is ExploreLoading) {
              return Center(child: CircularProgressIndicator());
            } else if (state is ExploreLoaded) {
              return SingleChildScrollView(
                child: Column(
                  children: [
                    _buildSectionHeader(
                      AppStrings.topics,
                      onSeeAll: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => TopicsPage(topics: state.topicList),
                          ),
                        );
                      },
                    ),
                    _buildTopicList(state.topicList), // Removed .take(3).toList()
                    _buildSectionHeader(AppStrings.popularTopics),
                    _buildNewsList(state.popularTopicNews, false),
                  ],
                ),
              );
            } else if (state is ExploreError) {
              return Center(child: Text('Error: ${state.message}'));
            }
            return Center(child: Text(AppStrings.noDataAvailable));
          },
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title, {VoidCallback? onSeeAll}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0), // Reduced from 8.0
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          if (onSeeAll != null)
            TextButton(
              onPressed: onSeeAll,
              child: Text('See All',
                style: TextStyle(
                  color: AppColors.textColor,
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildTopicList(List<Map<String, dynamic>> topics) {
    return Container(
      height: 220,
      child: ListView.builder(
        scrollDirection: Axis.vertical,
        itemCount: topics.length,
        itemBuilder: (context, index) {
          final topic = topics[index];
          return StatefulBuilder(
            builder: (context, setStateBtn) {
              bool isSaved = topic['isSaved'] ?? false;
              return ListTile(
                contentPadding: EdgeInsets.symmetric(horizontal: 0),
                leading: Image.asset(
                  topic['image'],
                  width: 60,
                  height: 60,
                  fit: BoxFit.cover,
                ),
                title: Text(
                  topic['title'],
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text(
                  topic['description'] ?? AppStrings.noDescriptionAvailable,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                trailing: OutlinedButton(
                  onPressed: () {
                    setStateBtn(() {
                      topic['isSaved'] = !isSaved;
                    });
                  },
                  style: OutlinedButton.styleFrom(
                    backgroundColor: isSaved
                        ? AppColors.primaryColor
                        : AppColors.backgroundColor,
                    side: BorderSide(color: AppColors.primaryColor),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(6),
                    ),
                  ),
                  child: Text(
                    isSaved ? AppStrings.saved : AppStrings.save,
                    style: TextStyle(
                      color: isSaved
                          ? AppColors.backgroundColor
                          : AppColors.primaryColor,
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }

  Widget _buildNewsList(List<NewsArticle> newsList, bool isTrending) {
    return SizedBox(
      height: isTrending ? 200 : 400,
      child: ListView.builder(
        scrollDirection: isTrending ? Axis.horizontal : Axis.vertical,
        itemCount: newsList.length,
        itemBuilder: (context, index) {
          final news = newsList[index];
          final isTopic = news.urlToImage.startsWith('assets/');
          return Padding(
            padding: const EdgeInsets.only(bottom: 16.0),
            child: GestureDetector(
              onTap: () {
                Navigator.pushNamed(
                  context,
                  RoutesName.newsScreen,
                  arguments: news,
                );
              },
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: isTopic
                        ? Image.asset(
                            news.urlToImage,
                            height: 100,
                            width: 100,
                            fit: BoxFit.cover,
                          )
                        : (news.urlToImage.isNotEmpty && !news.urlToImage.contains('via.placeholder.com')
                            ? Image.network(
                                news.urlToImage,
                                height: 100,
                                width: 100,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) {
                                  return Container(
                                    height: 100,
                                    width: 100,
                                    color: Colors.grey,
                                    child: Icon(Icons.error, color: Colors.red),
                                  );
                                },
                              )
                            : Container(
                                height: 100,
                                width: 100,
                                color: Colors.grey,
                                child: Icon(Icons.image_not_supported),
                              )
                          ),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          news.title,
                          style: TextStyle(
                              fontSize: 14, fontWeight: FontWeight.bold),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        SizedBox(height: 4),
                        Text(
                          news.description ?? AppStrings.noDescriptionAvailable,
                          style: TextStyle(
                              fontSize: 13, color: AppColors.subTextColor),
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                        ),
                        SizedBox(height: 4),
                        Text(
                          news.source.name,
                          style: TextStyle(
                              fontSize: 12, color: AppColors.subTextColor),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
