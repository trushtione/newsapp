import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/features/data/repository/notification_repository_impl.dart';
import 'package:news_app/features/domain/entities/colors.dart';
import 'package:news_app/features/presentation/Widgets/custom_search_bar.dart';
import 'package:news_app/features/presentation/blocs/news/news_bloc.dart';
import 'package:news_app/features/presentation/blocs/news/news_event.dart';
import 'package:news_app/features/presentation/blocs/news/news_state.dart';
import 'package:news_app/features/presentation/blocs/notification/notification_bloc.dart';
import 'package:news_app/features/presentation/views/authorprofile1_page.dart';
import 'package:news_app/features/presentation/views/bookmark_page.dart';
import 'package:news_app/features/presentation/views/explore_page.dart';
import 'package:news_app/features/presentation/views/notification_page.dart';
import 'package:news_app/features/presentation/views/trending_page.dart';

class Homepage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<Homepage> {
  int _selectedIndex = 0;
  final PageController _pageController = PageController();
  final TextEditingController searchController = TextEditingController();
  bool _isMounted = false;

  @override
  void initState() {
    super.initState();
    _isMounted = true;
    BlocProvider.of<NewsBloc>(context).add(FetchTrendingNews());
  }
  @override
  void dispose() {
    _isMounted = false;
    _pageController.dispose();
    searchController.dispose();
    super.dispose();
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: _selectedIndex != 0
          ? null
          : AppBar(
              backgroundColor: AppColors.backgroundColor,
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
                          builder: (context) => NotificationPage()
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
       Column(
        children: [
          CustomSearchBar(
            controller: searchController,
            onChanged: (query) {},
          ),
          Expanded(
            child: BlocBuilder<NewsBloc, NewsState>(
              builder: (context, state) {
                if (!_isMounted) return SizedBox(); 
                if (state is NewsLoading) {
                  return Center(child: CircularProgressIndicator());
                } else if (state is NewsLoaded) {
                  return SingleChildScrollView(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Trending News',
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              TextButton(
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => TrendingNewsPage(),
                                    ),
                                  );
                                },
                                child: Text('See All'),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(
                          height: 200,
                          child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            itemCount: state.trendingNews.length,
                            itemBuilder: (context, index) {
                              final article = state.trendingNews[index];
                              return Container(
                                width: 300,
                                margin: EdgeInsets.all(8.0),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    article.urlToImage != null
                                      ? Image.network(
                                            article.urlToImage,
                                            height: 120,
                                            width: double.infinity,
                                            fit: BoxFit.cover,
                                            errorBuilder: (context, error, stackTrace) {
                                            return Icon(Icons.error);
                                            },
                                          )
                                        : Container(
                                            height: 120, color: Colors.grey),
                                    SizedBox(height: 8),
                                    Text(
                                      article.title,
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Latest News',
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              TextButton(
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => NotificationPage(),
                                    ),
                                  );
                                },
                                child: Text('See All'),
                              ),
                            ],
                          ),
                        ),
                        ListView.builder(
                          shrinkWrap: true,
                          physics: ScrollPhysics(),
                          itemCount: state.latestNews.length,
                          itemBuilder: (context, index) {
                            final article = state.latestNews[index];
                            return ListTile(
                              title: Text(article.title),
                              subtitle: Text(article.description ?? ''),
                              leading: article.urlToImage != null
                                  ? SizedBox(
                                      width: 100,
                                      child: Image.network(
                                        article.urlToImage,
                                        fit: BoxFit.cover,
                                        errorBuilder:
                                            (context, error, stackTrace) {
                                          return Icon(Icons.error);
                                        },
                                      ),
                                    )
                                  : null,
                            );
                          },
                        ),
                      ],
                    ),
                  );
                } else if (state is NewsError) {
                  return Center(child: Text('Error: ${state.message}'));
                }
                return Center(child: Text('No data available'));
              },
            ),
          ),
        ],
      ),
          ExplorePage(),
          BookmarkPage(), 
          AuthorProfilePage(),
      ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: AppColors.backgroundColor,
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
        selectedItemColor: AppColors.primaryColor,
        unselectedItemColor: AppColors.subTextColor,
      ),
    );
  }

  Widget _buildColoredIcon(String assetPath, int index) {
    return Image.asset(
      assetPath,
      height: 24,
      color: _selectedIndex == index
          ? AppColors.primaryColor
          : AppColors.subTextColor,
    );
  }
}
