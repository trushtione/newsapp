import 'package:news_app/core/app_strings/app_keys.dart';
import 'package:news_app/export.dart';
import 'package:url_launcher/url_launcher.dart';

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
        appBar: AppBar(
          automaticallyImplyLeading: false,
          backgroundColor: AppColors.backgroundColor,
          centerTitle: true,
          title: Text(AppStrings.profile),
          actions: [
            Padding(
              padding: const EdgeInsets.only(right: 2.0),
              child: IconButton(
                icon: Image.asset(AppAssetStrings.settingsIcon,
                    width: 25, height: 25, fit: BoxFit.cover),
                onPressed: () {
                  Navigator.pushNamed(context, RoutesName.settingsPage);
                },
              ),
            
            ),
          ],
        ),
        body: DefaultTabController(
          length: 2,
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
                              side: BorderSide(color: AppColors.primaryColor),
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
                                      content:
                                          Text(AppStrings.websiteNotAvailable)),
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
                  SizedBox(width: 20),
                  Expanded(
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        backgroundColor: AppColors.primaryColor,
                        side: BorderSide(color: AppColors.primaryColor),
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
              TabBar(
                labelColor: Theme.of(context).primaryColor,
                unselectedLabelColor: AppColors.lightGrey,
                indicatorColor: Theme.of(context).primaryColor,
                tabs: [
                  Tab(text: AppStrings.news),
                  Tab(text: AppStrings.recent),
                ],
              ),
              Expanded(
                child: BlocBuilder<AuthorProfileBloc, AuthorProfileState>(
                  builder: (context, state) {
                    if (state is AuthorProfileLoading) {
                      return Center(child: CircularProgressIndicator());
                    } else if (state is AuthorProfileError) {
                      return Center(child: Text('Failed to load news: \\${state.message}'));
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
        padding: const EdgeInsets.symmetric(vertical: 8),
        itemBuilder: (context, index) {
          final article = articles[index];
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: InkWell(
              onTap: () {
                final newsArticle = NewsArticle.fromMap(article);
                Navigator.pushNamed(
                  context,
                  RoutesName.newsScreen,
                  arguments: newsArticle,
                );
              },
              child: Container(
                width: double.infinity,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: article['urlToImage'] != null
                          ? Image.network(
                              article['urlToImage'],
                              width: 120,
                              height: 120,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return Container(
                                  width: 120,
                                  height: 120,
                                  decoration: BoxDecoration(
                                    color: Colors.grey[300],
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Image.asset(
                                    AppAssetStrings.authorImage,
                                    fit: BoxFit.cover,
                                  ),
                                );
                              },
                            )
                          : Container(
                              width: 120,
                              height: 120,
                              color: Colors.grey[300],
                              child: Image.asset(
                                AppAssetStrings.authorImage,
                                fit: BoxFit.cover,
                              ),
                            ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: SizedBox(
                        height: 120,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              article['category'] ?? 'News',
                              style: const TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Expanded(
                              child: Text(
                                article['title'] ?? AppStrings.noTitle,
                                style: const TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600,
                                  height: 1.3,
                                ),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                CircleAvatar(
                                  radius: 12,
                                  backgroundImage: AssetImage(AppAssetStrings.authorImage),
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    AppStrings.authorName,
                                    style: const TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w500,
                                    ),
                                    overflow: TextOverflow.ellipsis,
                                    maxLines: 1,
                                    softWrap: false,
                                  ),
                                ),
                                IconButton(
                                  icon: const Icon(Icons.more_horiz),
                                  padding: EdgeInsets.zero,
                                  constraints: const BoxConstraints(),
                                  iconSize: 20,
                                  onPressed: () {},
                                ),
                              ],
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
      );
    }
    return Center(child: Text(AppStrings.noArticlesAvailable));
  }
}
