import 'package:firebase_auth/firebase_auth.dart';
import 'package:news_app/features/presentation/widgets/loading_indicator.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:news_app/core/app_strings/app_keys.dart';
import 'package:news_app/export.dart';
import 'package:url_launcher/url_launcher.dart';

class AuthorProfilePage extends StatefulWidget {
  @override
  _AuthorProfilePageState createState() => _AuthorProfilePageState();
}

class _AuthorProfilePageState extends State<AuthorProfilePage> {
  bool isFollowing = false;
  Map<String, dynamic>? _userData;
  bool _isLoading = true;
  String? _profileImageUrl;

  @override
  void initState() {
    super.initState();
    _loadUserProfile();
    context.read<AuthorProfileBloc>().add(FetchAuthorAndRecentNews());
  }

  Future<void> _loadUserProfile() async {
    try {
      final user = FirebaseAuth.instance.currentUser;
      if (user == null) {
        Navigator.pushReplacementNamed(context, RoutesName.loginScreen);
        return;
      }

      print('Loading profile for user: ${user.uid}');

      String? photoUrl = user.photoURL;
      if (photoUrl != null && photoUrl.isNotEmpty) {
        print('Found photoURL in Firebase Auth: $photoUrl');
        _profileImageUrl = photoUrl;
      }

      final userDoc = await FirebaseFirestore.instance
          .collection('users')
          .doc(user.uid)
          .get();

      if (userDoc.exists) {
        final userData = userDoc.data() as Map<String, dynamic>;
        print('Found user data in Firestore');

        setState(() {
          _userData = userData;

          if ((_profileImageUrl == null || _profileImageUrl!.isEmpty) &&
              userData['profileImage'] != null &&
              userData['profileImage'].toString().isNotEmpty) {
            print(
                'Setting profile image from Firestore: ${userData['profileImage']}');
            _profileImageUrl = userData['profileImage'] as String;
          } else {
            print('Using existing profile image: $_profileImageUrl');
          }

          _isLoading = false;
        });
      } else {
        print('No user data found in Firestore');
        setState(() => _isLoading = false);
      }
    } catch (e) {
      print('Error loading user profile: $e');
      setState(() => _isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to load profile')),
      );
    }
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
                  _isLoading
                      ? CircleAvatar(
                          radius: 40,
                          backgroundColor: AppColors.lightGrey,
                          child: CircularProgressIndicator(
                            valueColor: AlwaysStoppedAnimation<Color>(
                                AppColors.primaryColor),
                          ),
                        )
                      : _profileImageUrl != null && _profileImageUrl!.isNotEmpty
                          ? ClipOval(
                              child: Image.network(
                                _profileImageUrl!,
                                width: 80,
                                height: 80,
                                fit: BoxFit.cover,
                                errorBuilder: (_, error, stackTrace) {
                                  print(
                                      'Error loading profile image: $_profileImageUrl\nError: $error');
                                  final user =
                                      FirebaseAuth.instance.currentUser;
                                  final firestoreImageUrl =
                                      _userData?['profileImage']?.toString();

                                  if (firestoreImageUrl != null &&
                                      firestoreImageUrl.isNotEmpty) {
                                    user
                                        ?.updatePhotoURL(firestoreImageUrl)
                                        .then((_) {
                                      print(
                                          'Updated Firebase Auth photoURL to match Firestore');
                                      if (mounted) {
                                        setState(() {
                                          _profileImageUrl = firestoreImageUrl;
                                        });
                                      }
                                    }).catchError((e) {
                                      print(
                                          'Failed to update Firebase Auth photoURL: $e');
                                    });

                                    return CircleAvatar(
                                      radius: 40,
                                      backgroundColor: AppColors.lightGrey,
                                      child: CircularProgressIndicator(
                                        valueColor:
                                            AlwaysStoppedAnimation<Color>(
                                                AppColors.primaryColor),
                                      ),
                                    );
                                  }

                                  return _buildDefaultAvatar();
                                },
                                loadingBuilder: (_, child, loadingProgress) {
                                  if (loadingProgress == null) return child;
                                  return CircleAvatar(
                                    radius: 40,
                                    backgroundColor: AppColors.lightGrey,
                                    child: CircularProgressIndicator(
                                      value:
                                          loadingProgress.expectedTotalBytes !=
                                                  null
                                              ? loadingProgress
                                                      .cumulativeBytesLoaded /
                                                  loadingProgress
                                                      .expectedTotalBytes!
                                              : null,
                                      valueColor: AlwaysStoppedAnimation<Color>(
                                          AppColors.primaryColor),
                                    ),
                                  );
                                },
                              ),
                            )
                          : _buildDefaultAvatar(),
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
              _isLoading
                  ? Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 150,
                          height: 24,
                          color: AppColors.lightGrey,
                          margin: EdgeInsets.only(bottom: 8),
                        ),
                        Container(
                          width: 200,
                          height: 16,
                          color: AppColors.lightGrey,
                        ),
                      ],
                    )
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _userData?['fullName']?.toString().isNotEmpty == true
                              ? _userData!['fullName']
                              : 'User',
                          style: TextStyle(
                              fontSize: 20, fontWeight: FontWeight.bold),
                        ),
                        if (_userData?['bio']?.toString().isNotEmpty ==
                            true) ...{
                          SizedBox(height: 8),
                          Text(
                            _userData!['bio'],
                            style: TextStyle(
                                fontSize: 14, color: AppColors.textColor),
                          ),
                        },
                      ],
                    ),
              SizedBox(height: 16),
              Row(
                children: [
                  if (_userData?['website']?.toString().isNotEmpty == true) ...{
                    Expanded(
                      child: OutlinedButton(
                        style: OutlinedButton.styleFrom(
                          side: BorderSide(color: AppColors.primaryColor),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(6),
                          ),
                        ),
                        onPressed: () async {
                          String? websiteUrl =
                              _userData?['website']?.toString().trim();

                          if (websiteUrl != null &&
                              !websiteUrl.startsWith('http')) {
                            websiteUrl = 'https://$websiteUrl';
                          }

                          if (websiteUrl != null && websiteUrl.isNotEmpty) {
                            final uri = Uri.tryParse(websiteUrl);
                            if (uri != null && await canLaunchUrl(uri)) {
                              try {
                                await launchUrl(
                                  uri,
                                  mode: LaunchMode.externalApplication,
                                );
                              } catch (e) {
                                if (!mounted) return;
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                        'Could not open website: ${e.toString()}'),
                                    duration: Duration(seconds: 3),
                                  ),
                                );
                              }
                            } else {
                              if (!mounted) return;
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text('Invalid website URL'),
                                  duration: Duration(seconds: 3),
                                ),
                              );
                            }
                          }
                        },
                        child: Text(
                          'Website',
                          style: TextStyle(
                            color: AppColors.primaryColor,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 12),
                  },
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
                        Navigator.pushNamed(
                            context, RoutesName.editprofilePage);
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
                    if (state is AuthorProfileLoading &&
                        !(state is AuthorProfileLoaded)) {
                      return Center(child: AppLoadingIndicator());
                    } else if (state is AuthorProfileError) {
                      return Center(
                          child:
                              Text('Failed to load news: \${state.message}'));
                    } else if (state is AuthorProfileLoaded) {
                      return RefreshIndicator(
                        onRefresh: () async {
                          context.read<AuthorProfileBloc>().add(
                              FetchAuthorAndRecentNews(forceRefresh: true));
                          await Future.delayed(Duration(milliseconds: 500));
                        },
                        color: Theme.of(context).primaryColor,
                        backgroundColor:
                            Theme.of(context).scaffoldBackgroundColor,
                        child: TabBarView(
                          children: [
                            _buildNewsTab(state.authorNews),
                            _buildNewsTab(state.recentNews),
                          ],
                        ),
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

  Widget _buildDefaultAvatar() {
    return CircleAvatar(
      radius: 40,
      backgroundColor: AppColors.lightGrey,
      child: Icon(
        Icons.person,
        size: 40,
        color: AppColors.primaryColor,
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
                                _profileImageUrl != null &&
                                        _profileImageUrl!.isNotEmpty
                                    ? CircleAvatar(
                                        radius: 12,
                                        backgroundImage:
                                            NetworkImage(_profileImageUrl!),
                                        onBackgroundImageError:
                                            (error, stackTrace) {
                                          print(
                                              'Error loading profile image in card: $_profileImageUrl\nError: $error');

                                          final user =
                                              FirebaseAuth.instance.currentUser;
                                          final firestoreImageUrl =
                                              _userData?['profileImage']
                                                  ?.toString();

                                          if (firestoreImageUrl != null &&
                                              firestoreImageUrl.isNotEmpty) {
                                            if (mounted) {
                                              setState(() {
                                                _profileImageUrl =
                                                    firestoreImageUrl;
                                              });
                                            }
                                          } else if (user?.photoURL != null) {
                                            if (mounted) {
                                              setState(() {
                                                _profileImageUrl =
                                                    user?.photoURL;
                                              });
                                            }
                                          } else {
                                            if (mounted) {
                                              setState(() {
                                                _profileImageUrl = null;
                                              });
                                            }
                                          }
                                        },
                                      )
                                    : CircleAvatar(
                                        radius: 12,
                                        backgroundColor: AppColors.primaryColor,
                                        child: Text(
                                          _userData?['fullName']
                                                      ?.toString()
                                                      .isNotEmpty ==
                                                  true
                                              ? _userData!['fullName']
                                                  .toString()
                                                  .substring(0, 1)
                                                  .toUpperCase()
                                              : 'U',
                                          style: const TextStyle(
                                            fontSize: 10,
                                            color: Colors.white,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    _userData?['fullName']
                                                ?.toString()
                                                .isNotEmpty ==
                                            true
                                        ? _userData!['fullName']
                                        : 'User',
                                    style: const TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w500,
                                    ),
                                    overflow: TextOverflow.ellipsis,
                                    maxLines: 1,
                                    softWrap: false,
                                  ),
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
