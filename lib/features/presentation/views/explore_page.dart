import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/features/presentation/blocs/explore/explore_bloc.dart';
import 'package:news_app/features/presentation/blocs/explore/explore_event.dart';
import 'package:news_app/features/presentation/blocs/explore/explore_state.dart';
import 'package:news_app/features/data/model/news_article_model.dart';
import 'package:news_app/features/domain/entities/colors.dart';

class ExplorePage extends StatefulWidget {
  @override
  _ExplorePageState createState() => _ExplorePageState();
}

class _ExplorePageState extends State<ExplorePage> {
  int _selectedIndex = 0;
  final PageController _pageController = PageController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      try {
        final exploreBloc = BlocProvider.of<ExploreBloc>(context);
        exploreBloc.add(FetchExploreNews());
      } catch (e) {
        print('Error accessing ExploreBloc: $e');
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
      appBar: AppBar(
        automaticallyImplyLeading: false,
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
      body: BlocBuilder<ExploreBloc, ExploreState>(
        builder: (context, state) {
          if (state is ExploreLoading) {
            return Center(child: CircularProgressIndicator());
          } else if (state is ExploreLoaded) {
            return SingleChildScrollView(
              child: Column(
                children: [
                  _buildSectionHeader('Topics', () {}),
                  _buildNewsList(state.topicNews, false),
                  _buildSectionHeader('Popular Topics', () {}),
                  _buildNewsList(state.popularTopicNews, false),
                ],
              ),
            );
          } else if (state is ExploreError) {
            return Center(child: Text('Error: ${state.message}'));
          }
          return Center(child: Text('No data available'));
        },
      ),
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
            child: Text('See all', style: TextStyle(color: AppColors.primaryColor)),
          ),
        ],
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
          return Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Image.network(
                  news.urlToImage.isNotEmpty ? news.urlToImage : 'https://via.placeholder.com/150',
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
                  style: TextStyle(fontSize: 12, color: AppColors.subTextColor),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}