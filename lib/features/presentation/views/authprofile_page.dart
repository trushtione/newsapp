import 'package:news_app/export.dart';
import 'package:news_app/features/presentation/widgets/loading_indicator.dart';
import 'package:news_app/features/presentation/blocs/author/author_event.dart';
import 'package:news_app/features/presentation/blocs/author/author_state.dart';
import 'package:url_launcher/url_launcher.dart';

class ProfileScreen extends StatefulWidget {
  @override
  _ProfileScreenState createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool isFollowing = false;
  @override
  void initState() {
    super.initState();
    context.read<AuthorProfileBloc>().add(FetchAuthorAndRecentNews());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: AppBar(
        backgroundColor: AppColors.backgroundColor,
        leading: Padding(
          padding: const EdgeInsets.only(left: 16.0),
          child: IconButton(
            icon: Icon(Icons.arrow_back),
            onPressed: () {
              Navigator.pop(context);
            },
          ),
        ),
        actions: [
          PopupMenuButton<String>(
            onSelected: (value) {
              if (value == AppStrings.settings) {
                Navigator.pushReplacementNamed(
                    context, RoutesName.settingsPage);
              } else if (value == AppStrings.help) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(AppStrings.comingSoon),
                    duration: Duration(seconds: 2),
                  ),
                );
              }
            },
            itemBuilder: (context) => [
              PopupMenuItem(value: AppStrings.settings, child: Text(AppStrings.settings)),
              PopupMenuItem(value: AppStrings.help, child: Text(AppStrings.help)),
            ],
            icon: Padding(
              padding: const EdgeInsets.only(right: 16.0),
              child: Icon(Icons.more_vert),
            ),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          context.read<AuthorProfileBloc>().add(FetchAuthorAndRecentNews());
        },
        child: AppPagePadding(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    CircleAvatar(
                      radius: 40,
                      backgroundImage: AssetImage(AppAssetStrings.bbcNewsLogo),
                    ),
                    SizedBox(width: 16),
                    Expanded(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          _buildStat(AppStrings.followerCount, AppStrings.followers),
                          _buildStat(AppStrings.followingCount, AppStrings.following),
                          _buildStat(AppStrings.newsCount, AppStrings.news),
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 16),
                Text(
                  AppStrings.bbcNews,
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 8),
                Text(
                  AppStrings.bbcDescription,
                  style: TextStyle(fontSize: 14, color: AppColors.textColor),
                ),
                SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        style: OutlinedButton.styleFrom(
                          backgroundColor: isFollowing
                              ? AppColors.primaryColor
                              : AppColors.backgroundColor,
                          side: BorderSide(
                            color: AppColors.primaryColor,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(6),
                          ),
                        ),
                        onPressed: () {
                          setState(() {
                            isFollowing = !isFollowing;
                          });
                        },
                        child: Text(
                          isFollowing ? AppStrings.following : AppStrings.follow,
                          style: TextStyle(
                            color: isFollowing
                                ? AppColors.backgroundColor
                                : AppColors.primaryColor,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 8),
                    Expanded(
                      child: BlocBuilder<AuthorProfileBloc, AuthorProfileState>(
                        builder: (context, state) {
                          if (state is AuthorProfileLoading) {
                            return Center(child: AppLoadingIndicator());
                          } else if (state is AuthorProfileError) {
                            return Center(
                                child: Text(
                                    '${AppStrings.failedToLoadProfile} ${state.message}'));
                          } else if (state is AuthorProfileLoaded) {
                            return OutlinedButton(
                              style: OutlinedButton.styleFrom(
                                side: BorderSide(
                                  color: AppColors.primaryColor,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(6),
                                ),
                              ),
                              onPressed: () async {
                                final websiteUrl = state.authorData['website'];
                                if (websiteUrl != null && websiteUrl.isNotEmpty) {
                                  final uri = Uri.tryParse(websiteUrl);
                                  if (uri != null && await canLaunchUrl(uri)) {
                                    await launchUrl(uri,
                                        mode: LaunchMode.externalApplication);
                                  } else {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                          content:
                                              Text(AppStrings.invalidUrl)),
                                    );
                                  }
                                } else {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                        content: Text(AppStrings.websiteNotAvailable)),
                                  );
                                }
                              },
                              child: Text(
                                AppStrings.website,
                                style: TextStyle(
                                  color: AppColors.primaryColor,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            );
                          }
                          return Center(child: Text(AppStrings.noDataAvailable));
                        },
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 16),
                DefaultTabController(
                  length: 2,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      TabBar(
                        labelColor: Theme.of(context).primaryColor,
                        unselectedLabelColor: AppColors.lightGrey,
                        indicatorColor: Theme.of(context).primaryColor,
                        tabs: [
                          Tab(text: AppStrings.news),
                          Tab(text: AppStrings.recent),
                        ],
                      ),
                      SizedBox(
                        height: 400,
                        child: BlocBuilder<AuthorProfileBloc, AuthorProfileState>(
                          builder: (context, state) {
                            if (state is AuthorProfileLoading) {
                              return Center(child: AppLoadingIndicator());
                            } else if (state is AuthorProfileError) {
                              return Center(
                                  child: Text(
                                      'Failed to load news: ${state.message}'));
                            } else if (state is AuthorProfileLoaded) {
                              return TabBarView(
                                children: [
                                  _buildNewsTab(state.authorNews),
                                  _buildNewsTab(state.recentNews),
                                ],
                              );
                            }
                            return Center(child: Text(AppStrings.noArticlesAvailable));
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStat(String count, String label) {
    return Column(
      children: [
        Text(
          count,
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(fontSize: 14, color: AppColors.lightGrey),
        ),
      ],
    );
  }

  Widget _buildNewsTab(List<dynamic> articles) {
    if (articles.isNotEmpty) {
      return ListView.builder(
        itemCount: articles.length,
        itemBuilder: (context, index) {
          final article = articles[index];
          return ListTile(
            leading: article['urlToImage'] != null
                ? Image.network(article['urlToImage'],
                    width: 80, height: 80, fit: BoxFit.cover)
                : Icon(Icons.image_not_supported, size: 50, color: Colors.grey),
            title: Text(article['title'] ?? 'No Title'),
            onTap: () {
              final newsArticle = NewsArticle.fromMap(article);
              Navigator.pushNamed(
                context,
                RoutesName.newsScreen,
                arguments: newsArticle,
              );
            },
          );
        },
      );
    }
    return Center(child: Text(AppStrings.noArticlesAvailable));
  }
}
