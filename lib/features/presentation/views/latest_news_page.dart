import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/config/routes/routes_name.dart';
import 'package:news_app/features/domain/entities/colors.dart';
import 'package:news_app/features/presentation/Widgets/app_page_padding.dart';
import 'package:news_app/features/presentation/blocs/news/news_bloc.dart';
import 'package:news_app/features/presentation/blocs/news/news_event.dart';
import 'package:news_app/features/presentation/blocs/news/news_state.dart';
import 'package:news_app/features/presentation/views/detailnews_page.dart';
import 'package:news_app/core/app_strings/app_strings.dart';
import 'package:news_app/core/app_strings/app_asset_strings.dart';


class LatestNewsPage extends StatelessWidget {
  const LatestNewsPage({Key? key}) : super(key: key);

  final List<String> categories = const [
    AppStrings.all,
    AppStrings.sports,
    AppStrings.politics,
    AppStrings.business,
    AppStrings.health,
    AppStrings.travel,
    AppStrings.science,
    AppStrings.technology,
    AppStrings.money
  ];

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<NewsBloc>().add(FetchLatestNews());
    });
    return DefaultTabController(
      length: categories.length,
      child: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        behavior: HitTestBehavior.translucent,
        child: Scaffold(
          backgroundColor: AppColors.backgroundColor,
          body: SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppPagePadding(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                      Row(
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
                            onPressed: () => Navigator.pop(context),
                            child: const Text(
                              AppStrings.seeLess,
                              style: TextStyle(
                                fontSize: 14,
                                color: AppColors.textColor,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: TabBar(
                    isScrollable: true,
                    indicatorPadding: EdgeInsets.zero,
                    padding: EdgeInsets.zero,
                    labelPadding: const EdgeInsets.only(right: 16),
                    indicator: const BoxDecoration(),
                    labelColor: AppColors.primaryColor,
                    unselectedLabelColor: AppColors.darkGrey,
                    labelStyle: const TextStyle(
                      fontWeight: FontWeight.w500,
                      fontSize: 14,
                      height: 1.0,
                    ),
                    onTap: (index) {
                      final category = categories[index];
                      context.read<NewsBloc>().add(ChangeCategory(category));
                    },
                    tabs: categories
                        .map(
                          (category) => Tab(
                            child: Text(category),
                          ),
                        )
                        .toList(),
                  ),
                ),
                Expanded(
                  child: AppPagePadding(
                    child: BlocBuilder<NewsBloc, NewsState>(
                      builder: (context, state) {
                        if (state is NewsLoading) {
                          return const Center(
                              child: CircularProgressIndicator());
                        } else if (state is NewsLoaded) {
                          final filteredNews = state.latestNews;
                          return RefreshIndicator(
                            onRefresh: () async {
                              final selectedCategory = (state as NewsLoaded).selectedCategory;
                              context.read<NewsBloc>().add(FetchLatestNews(category: selectedCategory));
                            },
                            child: ListView.builder(
                              padding: const EdgeInsets.fromLTRB(0, 8, 0, 0),
                              itemCount: filteredNews.length,
                              itemBuilder: (context, index) {
                                final article = filteredNews[index];
                                return GestureDetector(
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) =>
                                            NewsScreen(article: article),
                                      ),
                                    );
                                  },
                                  child: Container(
                                    margin: const EdgeInsets.only(bottom: 16),
                                    child: Row(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        ClipRRect(
                                          borderRadius: BorderRadius.circular(8),
                                          child: (article.urlToImage != null &&
                                                  article.urlToImage!.isNotEmpty &&
                                                  !(article.urlToImage!.contains('via.placeholder.com')))
                                              ? Image.network(
                                                  article.urlToImage!,
                                                  width: 120,
                                                  height: 100,
                                                  fit: BoxFit.cover,
                                                  errorBuilder: (context, error, stackTrace) =>
                                                      Container(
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
                              },
                            ),
                          );
                        } else if (state is NewsError) {
                          return Center(child: Text('Error: ${state.message}'));
                        } else {
                          return const Center(
                              child: Text('Something went wrong'));
                        }
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
