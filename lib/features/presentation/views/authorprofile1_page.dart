import 'package:news_app/core/app_strings/app_keys.dart';
import 'package:news_app/export.dart';
import 'package:news_app/features/presentation/blocs/author/author_event.dart';
import 'package:news_app/features/presentation/blocs/author/author_state.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:news_app/core/app_strings/app_strings.dart';
import 'package:news_app/core/app_strings/app_asset_strings.dart';

class AuthorProfilePage extends StatefulWidget {
  @override
  _AuthorProfilePageState createState() => _AuthorProfilePageState();
}

class _AuthorProfilePageState extends State<AuthorProfilePage> {
  bool isFollowing = false;
  @override
  void initState() {
    super.initState();
    context.read<AuthorProfileBloc>().add(FetchAuthorAndRecentNews());
  }

  @override
  Widget build(BuildContext context) {
    return AppPagePadding(
      child: Scaffold(
        backgroundColor: AppColors.backgroundColor,
<<<<<<< HEAD
        appBar: AppBar(
          automaticallyImplyLeading: false,
          backgroundColor: AppColors.backgroundColor,
          centerTitle: true,
          title: Text("Profile"),
          actions: [
            IconButton(
              icon: Image.asset('assets/setting.png',
=======
        centerTitle: true,
        title: Text(AppStrings.profile),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: IconButton(
              icon: Image.asset(AppAssetStrings.settingsIcon,
>>>>>>> a14ac6982e203076df8cdbe2bfc03de29c9ea0de
                  width: 25, height: 25, fit: BoxFit.cover),
              onPressed: () {
                Navigator.pushNamed(context, RoutesName.settingsPage);
              },
            ),
<<<<<<< HEAD
          ],
        ),
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    radius: 40,
                    backgroundImage: AssetImage('assets/author.png'),
=======
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 40,
                  backgroundImage: AssetImage(AppAssetStrings.authorImage),
                ),
                SizedBox(width: 16),
                Expanded(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _buildStat("2156", AppStrings.followers),
                      _buildStat("560K", AppStrings.following),
                      _buildStat("23", AppStrings.news),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: 16),
            Text(
              AppStrings.authorName,
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Text(
              AppStrings.authorDescription,
              style: TextStyle(fontSize: 14, color: AppColors.textColor),
            ),
            SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: BlocBuilder<AuthorProfileBloc, AuthorProfileState>(
                    builder: (context, state) {
                      if (state is AuthorProfileLoading) {
                        return Center(child: CircularProgressIndicator());
                      } else if (state is AuthorProfileError) {
                        return Center(
                            child: Text(
                                'Failed to load profile: ${state.message}'));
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
                                      content: Text(AppStrings.invalidUrl)),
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
                SizedBox(width: 8),
                Expanded(
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      backgroundColor: AppColors.primaryColor,
                      side: BorderSide(
                        color: AppColors.primaryColor,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    onPressed: () {
                      Navigator.pushNamed(context, RoutesName.editprofilePage);
                    },
                    child: Text(
                      AppStrings.editProfile,
                      style: TextStyle(
                        color: AppColors.backgroundColor,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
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
>>>>>>> a14ac6982e203076df8cdbe2bfc03de29c9ea0de
                  ),
                  SizedBox(width: 16),
                  Expanded(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _buildStat("2156", "Followers"),
                        _buildStat("560K", "Following"),
                        _buildStat("23", "News"),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: 16),
              Text(
                "Wilson Franci",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 8),
              Text(
                "Lorem Ipsum is simply dummy text of the printing and typesetting industry.",
                style: TextStyle(fontSize: 14, color: AppColors.textColor),
              ),
              SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: BlocBuilder<AuthorProfileBloc, AuthorProfileState>(
                      builder: (context, state) {
                        if (state is AuthorProfileLoading) {
                          return Center(child: CircularProgressIndicator());
                        } else if (state is AuthorProfileError) {
                          return Center(
                              child: Text(
                                  'Failed to load profile: ${state.message}'));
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
                                            Text("Invalid or unreachable URL")),
                                  );
                                }
                              } else {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                      content: Text("Website not available")),
                                );
                              }
                            },
                            child: Text(
                              "Website",
                              style: TextStyle(
                                color: AppColors.primaryColor,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          );
                        }
<<<<<<< HEAD
                        return Center(child: Text('No data available'));
=======
                        return Center(child: Text(AppStrings.noArticlesAvailable));
>>>>>>> a14ac6982e203076df8cdbe2bfc03de29c9ea0de
                      },
                    ),
                  ),
                  SizedBox(width: 8),
                  Expanded(
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        backgroundColor: AppColors.primaryColor,
                        side: BorderSide(
                          color: AppColors.primaryColor,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      onPressed: () {
                        Navigator.pushNamed(context, RoutesName.editprofilePage);
                      },
                      child: Text(
                        "EditProfile",
                        style: TextStyle(
                          color: AppColors.backgroundColor,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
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
                        Tab(text: "News"),
                        Tab(text: "Recent"),
                      ],
                    ),
                    SizedBox(
                      height: 400,
                      child: BlocBuilder<AuthorProfileBloc, AuthorProfileState>(
                        builder: (context, state) {
                          if (state is AuthorProfileLoading) {
                            return Center(child: CircularProgressIndicator());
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
                          return Center(child: Text('No articles available'));
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            Navigator.pushNamed(context, RoutesName.createNewsPage);
          },
          backgroundColor: Theme.of(context).primaryColorDark,
          child: Icon(Icons.add, color: AppColors.backgroundColor),
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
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
        key: PageStorageKey<String>(AppKeys.authorNewsList),
        itemCount: articles.length,
        itemBuilder: (context, index) {
          final article = articles[index];
          return ListTile(
            key: ValueKey(article['id'] ?? index),
            leading: article['urlToImage'] != null
                ? Image.network(article['urlToImage'],
                    width: 80, height: 80, fit: BoxFit.cover)
                : Icon(Icons.image_not_supported, size: 50, color: Colors.grey),
            title: Text(article['title'] ?? AppStrings.noTitle),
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
