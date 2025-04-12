import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/config/routes/routes_name.dart';
import 'package:news_app/features/domain/entities/colors.dart';
import 'package:news_app/features/presentation/blocs/news/news_bloc.dart';
import 'package:news_app/features/presentation/blocs/news/news_event.dart';
import 'package:news_app/features/presentation/blocs/news/news_state.dart';

class LatestNewsPage extends StatelessWidget {
  const LatestNewsPage({Key? key}) : super(key: key);

  final List<String> categories = const [
    'All',
    'Sports',
    'Politics',
    'Business',
    'Health',
    'Travel',
    'Science',
    'Tech',
    'Money'
  ];

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: categories.length,
      child: Scaffold(
        backgroundColor: AppColors.backgroundColor,
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(32, 24, 32, 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 0.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                Padding(
                  padding: const EdgeInsets.only(left: 0), 
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Padding(
                        padding: EdgeInsets.only(left: 2),
                        child: Text(
                          'Latest',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text(
                          'See Less',
                          style: TextStyle(
                            fontSize: 14,
                            color: AppColors.textColor,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: 40, 
                  child: TabBar(
                    isScrollable: true,
                    padding: EdgeInsets.zero,
                    indicatorPadding: EdgeInsets.zero,
                    labelPadding: const EdgeInsets.only(right: 24), 
                    indicator: const BoxDecoration(),
                    labelColor: AppColors.primaryColor,
                    unselectedLabelColor: AppColors.darkGrey,
                    labelStyle: const TextStyle(
                      fontWeight: FontWeight.w500,
                      fontSize: 14,
                    ),
                    onTap: (index) {
                      context.read<NewsBloc>().add(ChangeCategory(categories[index]));
                    },
                    tabs: categories.map((category) => 
                      Tab(
                        child: Transform.translate(
                          offset: const Offset(-48, 0), 
                          child: Text(category),
                        ),
                      ),
                    ).toList(),
                  ),
                ),
                Expanded(
                  child: BlocBuilder<NewsBloc, NewsState>(
                    builder: (context, state) {
                      if (state is NewsLoading) {
                        return const Center(child: CircularProgressIndicator());
                      } else if (state is NewsLoaded) {
                        final filteredNews = state.latestNews.where((article) {
                          return state.selectedCategory == 'All' ||
                              article.category == state.selectedCategory;
                        }).toList();

                        return ListView.builder(
                          padding: const EdgeInsets.fromLTRB(8, 16, 8, 0),
                          itemCount: filteredNews.length,
                          itemBuilder: (context, index) {
                            final article = filteredNews[index];
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 20.0),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  if (article.urlToImage != null)
                                    ClipRRect(
                                      borderRadius: BorderRadius.circular(8),
                                      child: Image.network(
                                        article.urlToImage,
                                        width: 90,
                                        height: 90,
                                        fit: BoxFit.cover,
                                        errorBuilder:
                                            (context, error, stackTrace) =>
                                                const Icon(Icons.error),
                                      ),
                                    ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          article.category ?? '',
                                          style: TextStyle(
                                            color: AppColors.primaryColor,
                                            fontWeight: FontWeight.w500,
                                            fontSize: 12,
                                          ),
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          article.title,
                                          style: const TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.bold,
                                            color: AppColors.textColor,
                                          ),
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                        const SizedBox(height: 6),
                                        Row(
                                          children: [
                                            CircleAvatar(
                                              radius: 10,
                                              backgroundImage:
                                                  AssetImage('assets/bbc.png'),
                                            ),
                                            const SizedBox(width: 6),
                                            Text(
                                              article.source.name,
                                              style: const TextStyle(
                                                fontSize: 12,
                                                color: AppColors.lightGrey,
                                              ),
                                            ),
                                            const SizedBox(width: 10),
                                            const Icon(Icons.access_time,
                                                size: 14,
                                                color: AppColors.lightGrey),
                                            const SizedBox(width: 4),
                                            Text(
                                              '${article.publishedTime} ago',
                                              style: const TextStyle(
                                                fontSize: 12,
                                                color: AppColors.lightGrey,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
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
              ],
            ),
          ),
        ),
      ),
    );
  }
}
