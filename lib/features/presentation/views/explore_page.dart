import 'package:flutter/material.dart';
import 'package:news_app/features/presentation/widgets/loading_indicator.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/export.dart';
import 'package:news_app/features/presentation/views/topics_page.dart';
import 'package:news_app/features/presentation/blocs/choose_topics/choose_topics_bloc.dart';
import 'package:news_app/features/presentation/blocs/choose_topics/choose_topics_event.dart';
import 'package:news_app/features/presentation/blocs/choose_topics/choose_topics_state.dart';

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
        final exploreBloc = context.read<ExploreBloc>();
        final chooseTopicsBloc = context.read<ChooseTopicsBloc>();

        exploreBloc.add(FetchExploreNews());
        chooseTopicsBloc.add(LoadSavedTopics());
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
    return BlocBuilder<ChooseTopicsBloc, ChooseTopicsState>(
      builder: (context, chooseTopicsState) {
        return Scaffold(
          backgroundColor: AppColors.backgroundColor,
          appBar: PreferredSize(
            preferredSize: Size.fromHeight(50),
            child: Padding(
              padding: const EdgeInsets.only(left: 8, top: 8),
              child: AppBar(
                backgroundColor: AppColors.backgroundColor,
                elevation: 0,
                scrolledUnderElevation: 0,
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
                  return Center(child: AppLoadingIndicator());
                } else if (state is ExploreLoaded) {
                  return Column(
                    children: [
                      _buildSectionHeader(
                        AppStrings.topics,
                        onSeeAll: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => MultiBlocProvider(
                                providers: [
                                  BlocProvider.value(
                                    value: context.read<ChooseTopicsBloc>(),
                                  ),
                                ],
                                child: TopicsPage(topics: state.topicList),
                              ),
                            ),
                          );
                        },
                      ),
                      _buildTopicList(state.topicList),
                      _buildSectionHeader(AppStrings.popularTopics),
                      Expanded(
                        child: _buildNewsList(state.popularTopicNews, false),
                      ),
                    ],
                  );
                } else if (state is ExploreError) {
                  return Center(child: Text('Error: ${state.message}'));
                }
                return Center(child: Text(AppStrings.noDataAvailable));
              },
            ),
          ),
        );
      },
    );
  }

  Widget _buildSectionHeader(String title, {VoidCallback? onSeeAll}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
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
              child: Text(
                'See All',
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
    return BlocBuilder<ChooseTopicsBloc, ChooseTopicsState>(
      builder: (context, state) {
        final visibleTopics = topics.take(3).toList();

        return Column(
          children: visibleTopics.map((topic) {
            final topicTitle = topic['title'] as String;
            final isSaved = state.selectedTopics.contains(topicTitle);

            return ListTile(
              contentPadding: EdgeInsets.symmetric(horizontal: 0, vertical: 4),
              leading: Image.asset(
                topic['image'],
                width: 60,
                height: 60,
                fit: BoxFit.cover,
              ),
              title: Text(
                topicTitle,
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(
                topic['description'] ?? AppStrings.noDescriptionAvailable,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              trailing: OutlinedButton(
                onPressed: () {
                  final bloc = context.read<ChooseTopicsBloc>();
                  bloc.add(SelectTopic(topicTitle));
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
          }).toList(),
        );
      },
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
              onTap: () async {
                final result = await Navigator.pushNamed(
                  context,
                  RoutesName.newsScreen,
                  arguments: news,
                );
                if (result != null &&
                    result is Map &&
                    result['reported'] == true) {}
              },
              child: Container(
                height: 130,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 120,
                      height: 130,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: isTopic
                            ? Image.asset(
                                news.urlToImage,
                                height: double.infinity,
                                fit: BoxFit.cover,
                              )
                            : (news.urlToImage.isNotEmpty &&
                                    !news.urlToImage
                                        .contains('via.placeholder.com')
                                ? Image.network(
                                    news.urlToImage,
                                    height: double.infinity,
                                    width: double.infinity,
                                    fit: BoxFit.cover,
                                    errorBuilder: (context, error, stackTrace) {
                                      return Container(
                                        color: Colors.grey,
                                        child: Icon(Icons.error,
                                            color: Colors.red),
                                      );
                                    },
                                  )
                                : Container(
                                    color: Colors.grey,
                                    child: Icon(Icons.image_not_supported),
                                  )),
                      ),
                    ),
                    SizedBox(width: 12),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(left: 12.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  news.title,
                                  style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.bold,
                                      height: 1.2),
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                SizedBox(height: 2),
                                Text(
                                  news.description ??
                                      AppStrings.noDescriptionAvailable,
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: AppColors.subTextColor,
                                    height: 1.4,
                                  ),
                                  maxLines: 4,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                            ),
                            Text(
                              news.source.name,
                              style: TextStyle(
                                fontSize: 11,
                                color: AppColors.subTextColor,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
