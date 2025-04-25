import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/config/routes/routes_name.dart';
import 'package:news_app/features/domain/entities/colors.dart';
import 'package:news_app/features/presentation/Widgets/custom_search_bar.dart';
import 'package:news_app/features/presentation/blocs/news/news_bloc.dart';
import 'package:news_app/features/presentation/blocs/news/news_event.dart';
import 'package:news_app/features/presentation/blocs/news/news_state.dart';
import 'package:news_app/features/presentation/views/authorprofile1_page.dart';
import 'package:news_app/features/presentation/views/bookmark_page.dart';
import 'package:news_app/features/presentation/views/explore_page.dart';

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
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      behavior: HitTestBehavior.translucent,
      child: Scaffold(
        backgroundColor: AppColors.backgroundColor,
        appBar: _selectedIndex != 0
            ? null
            : AppBar(
                automaticallyImplyLeading: false,
                backgroundColor: AppColors.backgroundColor,
                title: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Image.asset(
                        'assets/kabar.png',
                        height: 35,
                      ),
                      GestureDetector(
                        onTap: () {
                          Navigator.pushNamed(
                              context, RoutesName.notificationPage);
                        },
                        child: Image.asset(
                          'assets/notification_icon.png',
                          height: 50,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: PageView(
            controller: _pageController,
            onPageChanged: (index) {
              setState(() {
                _selectedIndex = index;
              });
            },
            children: [
              Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: CustomSearchBar(
                      controller: searchController,
                      onChanged: (query) {
                        context.read<NewsBloc>().add(SearchNews(query));
                      },
                    ),
                  ),
                  Expanded(
                    child: RefreshIndicator(
                      onRefresh: () async {
                        BlocProvider.of<NewsBloc>(context)
                            .add(FetchTrendingNews());
                      },
                      child: BlocBuilder<NewsBloc, NewsState>(
                        builder: (context, state) {
                          if (!_isMounted) return SizedBox();
                          if (state is NewsLoading) {
                            return Center(child: CircularProgressIndicator());
                          } else if (state is NewsLoaded) {
                            return SingleChildScrollView(
                              physics: AlwaysScrollableScrollPhysics(),
                              child: Column(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 16.0, vertical: 8.0),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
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
                                            Navigator.pushNamed(context,
                                                RoutesName.trendingNewsPage);
                                          },
                                          child: Text(
                                            'See All',
                                            style: TextStyle(
                                                color: AppColors.textColor),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  SizedBox(
                                    height: 180,
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 16.0),
                                      child: ListView.builder(
                                        padding:
                                            const EdgeInsets.only(right: 16.0),
                                        scrollDirection: Axis.horizontal,
                                        itemCount:
                                            state.filteredTrendingNews.length,
                                        itemBuilder: (context, index) {
                                          final article =
                                              state.filteredTrendingNews[index];
                                          return GestureDetector(
                                            onTap: () {
                                              Navigator.pushNamed(
                                                context,
                                                RoutesName.newsScreen,
                                                arguments: article,
                                              );
                                            },
                                            child: Container(
                                              margin:
                                                  EdgeInsets.only(right: 16),
                                              width: 280,
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  ClipRRect(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            8),
                                                    child: article.urlToImage !=
                                                                null &&
                                                            article.urlToImage!
                                                                .isNotEmpty
                                                        ? Image.network(
                                                            article.urlToImage!,
                                                            height: 120,
                                                            width:
                                                                double.infinity,
                                                            fit: BoxFit.cover,
                                                            errorBuilder:
                                                                (context, error,
                                                                    stackTrace) {
                                                              return Container(
                                                                height: 120,
                                                                width: double
                                                                    .infinity,
                                                                color: Colors
                                                                    .grey[300],
                                                                child: Icon(Icons
                                                                    .broken_image),
                                                              );
                                                            },
                                                          )
                                                        : Container(
                                                            height: 120,
                                                            width:
                                                                double.infinity,
                                                            color: Colors
                                                                .grey[300],
                                                            child: Icon(Icons
                                                                .image_not_supported),
                                                          ),
                                                  ),
                                                  Padding(
                                                    padding:
                                                        const EdgeInsets.only(
                                                            top: 8),
                                                    child: Text(
                                                      article.title,
                                                      style: TextStyle(
                                                        fontSize: 16,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                      ),
                                                      maxLines: 2,
                                                      overflow:
                                                          TextOverflow.ellipsis,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          );
                                        },
                                      ),
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 16.0, vertical: 8.0),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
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
                                                Navigator.pushNamed(context,
                                                    RoutesName.latestNewsPage);
                                              },
                                              child: Text(
                                                'See All',
                                                style: TextStyle(
                                                    color: AppColors.textColor),
                                              ),
                                            ),
                                          ],
                                        ),
                                        SingleChildScrollView(
                                          scrollDirection: Axis.horizontal,
                                          child: Row(
                                            children: [
                                              _buildTabChip(
                                                  'All', context, state),
                                              _buildTabChip(
                                                  'Sports', context, state),
                                              _buildTabChip(
                                                  'Politics', context, state),
                                              _buildTabChip(
                                                  'Business', context, state),
                                              _buildTabChip(
                                                  'Health', context, state),
                                              _buildTabChip(
                                                  'Travel', context, state),
                                              _buildTabChip(
                                                  'Science', context, state),
                                              _buildTabChip(
                                                  'Technology', context, state),
                                              _buildTabChip(
                                                  'Art', context, state),
                                              _buildTabChip(
                                                  'Money', context, state),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  ListView.builder(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 16.0),
                                    shrinkWrap: true,
                                    physics: ScrollPhysics(),
                                    itemCount: state.filteredLatestNews.length,
                                    itemBuilder: (context, index) {
                                      final filteredNews = state.latestNews
                                          .where((article) =>
                                              state.selectedCategory == 'All' ||
                                              article.category ==
                                                  state.selectedCategory)
                                          .toList();
                                      final article =
                                          state.filteredLatestNews[index];

                                      return GestureDetector(
                                        onTap: () {
                                          Navigator.pushNamed(
                                            context,
                                            RoutesName.newsScreen,
                                            arguments: article,
                                          );
                                        },
                                        child: Container(
                                          margin:
                                              const EdgeInsets.only(bottom: 16),
                                          child: Row(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              ClipRRect(
                                                borderRadius:
                                                    BorderRadius.circular(8),
                                                child: article.urlToImage !=
                                                            null &&
                                                        article.urlToImage!
                                                            .isNotEmpty
                                                    ? Image.network(
                                                        article.urlToImage!,
                                                        width: 120,
                                                        height: 100,
                                                        fit: BoxFit.cover,
                                                        errorBuilder: (context,
                                                                error,
                                                                stackTrace) =>
                                                            Container(
                                                          width: 120,
                                                          height: 100,
                                                          color:
                                                              Colors.grey[300],
                                                          child: Icon(Icons
                                                              .broken_image),
                                                        ),
                                                      )
                                                    : Container(
                                                        width: 120,
                                                        height: 100,
                                                        color: Colors.grey[300],
                                                        child: Icon(Icons
                                                            .image_not_supported),
                                                      ),
                                              ),
                                              SizedBox(width: 12),
                                              Expanded(
                                                child: Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Text(
                                                      article.title,
                                                      style: TextStyle(
                                                        fontSize: 16,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                      ),
                                                      maxLines: 2,
                                                      overflow:
                                                          TextOverflow.ellipsis,
                                                    ),
                                                    SizedBox(height: 4),
                                                    Text(
                                                      article.description ?? '',
                                                      maxLines: 2,
                                                      overflow:
                                                          TextOverflow.ellipsis,
                                                      style: TextStyle(
                                                        color: Colors.grey[700],
                                                        fontSize: 14,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              )
                                            ],
                                          ),
                                        ),
                                      );
                                    },
                                  )
                                ],
                              ),
                            );
                          } else if (state is NewsError) {
                            return Center(
                                child: Text('Error: ${state.message}'));
                          }
                          return Center(child: Text('No data available'));
                        },
                      ),
                    ),
                  ),
                ],
              ),
              ExplorePage(),
              BookmarkPage(),
              AuthorProfilePage(),
            ],
          ),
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

  Widget _buildTabChip(String label, BuildContext context, NewsLoaded state) {
    final bool isSelected = state.selectedCategory == label;

    return GestureDetector(
      onTap: () {
        context.read<NewsBloc>().add(ChangeCategory(label));
      },
      child: Container(
        margin: EdgeInsets.only(right: 8),
        padding: EdgeInsets.symmetric(horizontal: 0, vertical: 6),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: isSelected ? AppColors.primaryColor : AppColors.textColor,
          ),
        ),
      ),
    );
  }
}
