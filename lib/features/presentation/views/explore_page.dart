<<<<<<< HEAD
import 'package:news_app/export.dart';
=======
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/config/routes/routes_name.dart';
import 'package:news_app/features/presentation/blocs/explore/explore_bloc.dart';
import 'package:news_app/features/presentation/blocs/explore/explore_event.dart';
import 'package:news_app/features/presentation/blocs/explore/explore_state.dart';
import 'package:news_app/features/data/model/news_article_model.dart';
import 'package:news_app/features/domain/entities/colors.dart';
import 'package:news_app/core/app_strings/app_strings.dart';
>>>>>>> a14ac6982e203076df8cdbe2bfc03de29c9ea0de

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
        preferredSize: Size.fromHeight(70),
        child: Padding(
          padding: const EdgeInsets.only(left: 2, top: 16),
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
                    _buildSectionHeader(AppStrings.topics),
                    _buildTopicList(state.topicList),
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

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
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
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  isTopic
                      ? Image.asset(
                          news.urlToImage,
                          height: 120,
                          width: 200,
                          fit: BoxFit.cover,
                        )
                      : Image.network(
                          news.urlToImage.isNotEmpty
                              ? news.urlToImage
                              : 'https://via.placeholder.com/150',
                          height: 120,
                          width: 200,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              height: 120,
                              width: 200,
                              color: Colors.grey,
                              child: Icon(Icons.error, color: Colors.red),
                            );
                          },
                        ),
                  SizedBox(height: 8),
                  Text(
                    news.title,
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(
                    news.source.name,
                    style:
                        TextStyle(fontSize: 12, color: AppColors.subTextColor),
                  ),
                  if (!isTopic && news.source.name.isNotEmpty)
                    Text(
                      news.source.name,
                      style: TextStyle(
                          fontSize: 12, color: AppColors.subTextColor),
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
