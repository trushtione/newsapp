import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/config/routes/routes_name.dart';
import 'package:news_app/core/app_strings/app_strings.dart';
import 'package:news_app/features/domain/entities/colors.dart';
import 'package:news_app/features/presentation/Widgets/custom_search_bar.dart';
import 'package:news_app/features/presentation/blocs/news/news_bloc.dart';
import 'package:news_app/features/presentation/blocs/news/news_event.dart';
import 'package:news_app/features/presentation/blocs/news/news_state.dart';

class HomeTab extends StatefulWidget {
  const HomeTab({Key? key}) : super(key: key);

  @override
  State<HomeTab> createState() => _HomeTabState();
}

class _HomeTabState extends State<HomeTab> with AutomaticKeepAliveClientMixin {
  final TextEditingController searchController = TextEditingController();

  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();
    context.read<NewsBloc>().add(FetchTrendingNews());
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return Column(
      children: [
        CustomSearchBar(
          controller: searchController,
          onChanged: (query) {
            context.read<NewsBloc>().add(SearchNews(query));
          },
        ),
        Expanded(
          child: RefreshIndicator(
            onRefresh: () async {
              context.read<NewsBloc>().add(FetchTrendingNews());
            },
            child: BlocBuilder<NewsBloc, NewsState>(
              builder: (context, state) {
                if (state is NewsLoading) {
                  return Center(child: Text(AppStrings.loading));
                } else if (state is NewsLoaded) {
                  return SingleChildScrollView(
                    physics: AlwaysScrollableScrollPhysics(),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _buildTrendingSection(state),
                        _buildLatestSection(state),
                      ],
                    ),
                  );
                } else if (state is NewsError) {
                  return Center(child: Text('Error: ${state.message}'));
                }
                return Center(child: Text(AppStrings.noDataAvailable));
              },
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTrendingSection(NewsLoaded state) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                  Navigator.pushNamed(context, RoutesName.trendingNewsPage);
                },
                child: Text(
                  AppStrings.seeAll,
                  style: TextStyle(color: AppColors.textColor),
                ),
              ),
            ],
          ),
        ),
        SizedBox(
          height: 180,
          child: ListView.builder(
            key: PageStorageKey<String>('trending_news_list'),
            padding: const EdgeInsets.only(right: 16.0),
            scrollDirection: Axis.horizontal,
            itemCount: state.filteredTrendingNews.length,
            itemBuilder: (context, index) {
              final article = state.filteredTrendingNews[index];
              return _buildTrendingNewsItem(article);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildLatestSection(NewsLoaded state) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                  Navigator.pushNamed(context, RoutesName.latestNewsPage);
                },
                child: Text(
                  AppStrings.seeAll,
                  style: TextStyle(color: AppColors.textColor),
                ),
              ),
            ],
          ),
        ),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              _buildTabChip(AppStrings.all, context, state),
              _buildTabChip(AppStrings.sports, context, state),
              _buildTabChip(AppStrings.politics, context, state),
              _buildTabChip(AppStrings.business, context, state),
              _buildTabChip(AppStrings.health, context, state),
              _buildTabChip(AppStrings.travel, context, state),
              _buildTabChip(AppStrings.science, context, state),
              _buildTabChip(AppStrings.technology, context, state),
              _buildTabChip(AppStrings.art, context, state),
              _buildTabChip(AppStrings.money, context, state),
            ],
          ),
        ),
        ListView.builder(
          key: PageStorageKey<String>('latest_news_list'),
          padding: EdgeInsets.zero,
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          itemCount: state.filteredLatestNews.length,
          itemBuilder: (context, index) {
            final article = state.filteredLatestNews[index];
            return _buildLatestNewsItem(article);
          },
        ),
      ],
    );
  }

  Widget _buildTrendingNewsItem(dynamic article) {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(
          context,
          RoutesName.newsScreen,
          arguments: article,
        );
      },
      child: Container(
        margin: EdgeInsets.only(right: 16),
        width: 280,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: article.urlToImage != null && article.urlToImage!.isNotEmpty
                  ? Image.network(
                      article.urlToImage!,
                      height: 120,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          height: 120,
                          width: double.infinity,
                          color: Colors.grey[300],
                          child: Icon(Icons.broken_image),
                        );
                      },
                    )
                  : Container(
                      height: 120,
                      width: double.infinity,
                      color: Colors.grey[300],
                      child: Icon(Icons.image_not_supported),
                    ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Text(
                article.title,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLatestNewsItem(dynamic article) {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(
          context,
          RoutesName.newsScreen,
          arguments: article,
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: article.urlToImage != null && article.urlToImage!.isNotEmpty
                  ? Image.network(
                      article.urlToImage!,
                      width: 120,
                      height: 100,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) => Container(
                        width: 120,
                        height: 100,
                        color: Colors.grey[300],
                        child: Icon(Icons.broken_image),
                      ),
                    )
                  : Container(
                      width: 120,
                      height: 100,
                      color: Colors.grey[300],
                      child: Icon(Icons.image_not_supported),
                    ),
            ),
            SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    article.title,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: 4),
                  Text(
                    article.description ?? '',
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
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
  }

  Widget _buildTabChip(String label, BuildContext context, NewsLoaded state) {
    final bool isSelected = state.selectedCategory == label;

    return GestureDetector(
      onTap: () {
        if (!isSelected) {
          context.read<NewsBloc>().add(ChangeCategory(label));
        }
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