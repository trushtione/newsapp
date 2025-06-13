import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/config/routes/routes_name.dart';
import 'package:news_app/core/app_strings/app_asset_strings.dart';
import 'package:news_app/core/app_strings/app_strings.dart';
import 'package:news_app/features/data/model/news_article_model.dart';
import 'package:news_app/features/domain/entities/colors.dart';
import 'package:news_app/features/presentation/Widgets/custom_search_bar.dart';
import 'package:news_app/features/presentation/blocs/news/news_bloc.dart';
import 'package:news_app/features/presentation/blocs/news/news_event.dart';
import 'package:news_app/features/presentation/blocs/news/news_state.dart';
import 'package:news_app/features/presentation/widgets/loading_indicator.dart';
import 'package:news_app/features/presentation/views/bookmark_page.dart';
import 'package:news_app/features/presentation/views/explore_page.dart';
import 'package:news_app/features/presentation/views/authorprofile1_page.dart';
import 'package:news_app/features/presentation/views/detailnews_page.dart';

class Homepage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<Homepage> {
  int _selectedIndex = 0;
  final TextEditingController searchController = TextEditingController();
  bool _isMounted = false;

  final List<Widget> _pages = [
    Container(),
    ExplorePage(),
    BookmarkPage(),
    AuthorProfilePage(),
  ];

  @override
  void initState() {
    super.initState();
    _isMounted = true;
    BlocProvider.of<NewsBloc>(context).add(FetchTrendingNews());
  }

  @override
  void dispose() {
    _isMounted = false;
    searchController.dispose();
    super.dispose();
  }

  void _onItemTapped(int index) {
    if (_selectedIndex != index) {
      setState(() {
        _selectedIndex = index;
      });
    }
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
                  padding: const EdgeInsets.symmetric(horizontal: 0.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Image.asset(
                        AppAssetStrings.kabarLogo,
                        height: 35,
                      ),
                      GestureDetector(
                        onTap: () {
                          Navigator.pushNamed(
                              context, RoutesName.notificationPage);
                        },
                        child: Image.asset(
                          AppAssetStrings.notificationIcon,
                          height: 50,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
        body: IndexedStack(
          index: _selectedIndex,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Column(
                children: [
                  CustomSearchBar(
                    controller: searchController,
                    onChanged: (query) {
                      context.read<NewsBloc>().add(SearchNews(query));
                    },
                  ),
                  Expanded(
                    child: RefreshIndicator(
                      color: AppColors.primaryColor,
                      backgroundColor: AppColors.backgroundColor,
                      onRefresh: () async {
                        BlocProvider.of<NewsBloc>(context)
                            .add(FetchTrendingNews());
                      },
                      child: BlocBuilder<NewsBloc, NewsState>(
                        builder: (context, state) {
                          if (!_isMounted) return SizedBox();
                          if (state is NewsLoading) {
                            return const AppLoadingIndicator();
                          } else if (state is NewsLoaded) {
                            return SingleChildScrollView(
                              physics: AlwaysScrollableScrollPhysics(),
                              child: Column(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 0.0,
                                      vertical: 8.0,
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          AppStrings.trendingNews,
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
                                            AppStrings.seeAll,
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
                                          horizontal: 0.0),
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
                                            onTap: () async {
                                              final result =
                                                  await Navigator.push(
                                                context,
                                                MaterialPageRoute(
                                                  builder: (context) =>
                                                      NewsScreen(
                                                    article: article,
                                                  ),
                                                ),
                                              );

                                              if (result != null &&
                                                  result is Map &&
                                                  (result['reported'] == true ||
                                                      result['report'] ==
                                                          true)) {
                                                context.read<NewsBloc>().add(
                                                    RemoveNewsArticle(
                                                        result['article']
                                                            as NewsArticle,
                                                        listType: NewsListType
                                                            .trending));
                                                ScaffoldMessenger.of(context)
                                                    .showSnackBar(
                                                  SnackBar(
                                                      content: Text(
                                                          'News reported and removed.')),
                                                );
                                              }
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
                                        horizontal: 0.0, vertical: 8.0),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text(
                                              AppStrings.latestNews,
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
                                                AppStrings.seeAll,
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
                                              _buildTabChip(AppStrings.all,
                                                  context, state),
                                              _buildTabChip(AppStrings.sports,
                                                  context, state),
                                              _buildTabChip(AppStrings.politics,
                                                  context, state),
                                              _buildTabChip(AppStrings.business,
                                                  context, state),
                                              _buildTabChip(AppStrings.health,
                                                  context, state),
                                              _buildTabChip(AppStrings.travel,
                                                  context, state),
                                              _buildTabChip(AppStrings.science,
                                                  context, state),
                                              _buildTabChip(
                                                  AppStrings.technology,
                                                  context,
                                                  state),
                                              _buildTabChip(AppStrings.art,
                                                  context, state),
                                              _buildTabChip(AppStrings.money,
                                                  context, state),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  ListView.builder(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 0.0),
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
                                        onTap: () async {
                                          final result = await Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                              builder: (context) =>
                                                  MultiBlocProvider(
                                                providers: [
                                                  BlocProvider<NewsBloc>.value(
                                                    value: context
                                                        .read<NewsBloc>(),
                                                  ),
                                                ],
                                                child: NewsScreen(
                                                  article: article,
                                                ),
                                              ),
                                            ),
                                          );

                                          if (result != null &&
                                              result is Map &&
                                              (result['reported'] == true ||
                                                  result['report'] == true)) {
                                            context.read<NewsBloc>().add(
                                                RemoveNewsArticle(
                                                    result['article']
                                                        as NewsArticle,
                                                    listType: NewsListType
                                                        .latest));
                                            ScaffoldMessenger.of(context)
                                                .showSnackBar(
                                              SnackBar(
                                                  content: Text(
                                                      'News reported and removed.')),
                                            );
                                          }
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
                          return Center(
                              child: Text(AppStrings.noDataAvailable));
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ),
            _pages[1],
            _pages[2],
            _pages[3],
          ],
        ),
        bottomNavigationBar: Theme(
          data: Theme.of(context).copyWith(
            highlightColor: Colors.transparent,
            splashColor: Colors.transparent,
            splashFactory: NoSplash.splashFactory,
          ),
          child: BottomNavigationBar(
            backgroundColor: AppColors.backgroundColor,
            currentIndex: _selectedIndex,
            onTap: _onItemTapped,
            type: BottomNavigationBarType.fixed,
            enableFeedback: false,
            items: [
              BottomNavigationBarItem(
                icon: _buildColoredIcon(AppAssetStrings.homeIcon, 0),
                label: AppStrings.home,
              ),
              BottomNavigationBarItem(
                icon: _buildColoredIcon(AppAssetStrings.exploreIcon, 1),
                label: AppStrings.explore,
              ),
              BottomNavigationBarItem(
                icon: _buildColoredIcon(AppAssetStrings.bookmark, 2),
                label: AppStrings.bookmarks,
              ),
              BottomNavigationBarItem(
                icon: _buildColoredIcon(AppAssetStrings.profileIcon, 3),
                label: AppStrings.profile,
              ),
            ],
            selectedItemColor: AppColors.primaryColor,
            unselectedItemColor: AppColors.subTextColor,
          ),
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
