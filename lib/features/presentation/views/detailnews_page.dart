import 'package:news_app/export.dart';
import 'package:news_app/features/presentation/blocs/explore/explore_bloc.dart';
import 'package:news_app/features/presentation/blocs/explore/explore_event.dart'
    as explore_events;
import 'package:news_app/features/presentation/blocs/news/news_bloc.dart';
import 'package:news_app/features/presentation/blocs/news/news_event.dart'
    as news_events;
import 'package:news_app/features/presentation/blocs/bookmark_list/bookmark_list_bloc.dart';
import 'package:news_app/features/presentation/blocs/bookmark_list/bookmark_list_event.dart'
    as bookmark_events;

class NewsScreen extends StatefulWidget {
  final NewsArticle article;

  const NewsScreen({Key? key, required this.article}) : super(key: key);

  @override
  State<NewsScreen> createState() => _NewsScreenState();
}

class _NewsScreenState extends State<NewsScreen> {
  bool _isFollowing = true;
  bool isLiked = false;

  void toggleFollow() {
    setState(() {
      _isFollowing = !_isFollowing;
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      behavior: HitTestBehavior.translucent,
      child: Scaffold(
        backgroundColor: AppColors.backgroundColor,
        appBar: AppBar(
          backgroundColor: AppColors.backgroundColor,
          leading: Padding(
            padding: const EdgeInsets.only(left: 8.0),
            child: IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: () => Navigator.pop(context),
            ),
          ),
          actions: [
            IconButton(
              icon: Image.asset(AppAssetStrings.detailShare),
              onPressed: () {
                Share.share(
                  '${widget.article.title}\n\n${widget.article.url}',
                  subject: AppStrings.checkOutNews,
                );
              },
            ),
            Padding(
              padding: const EdgeInsets.only(right: 8.0),
              child: PopupMenuButton<String>(
                icon: Image.asset(AppAssetStrings.three),
                onSelected: (value) {
                  if (value == 'Report') {
                    context
                        .read<ExploreBloc>()
                        .add(explore_events.ReportArticle(widget.article));
                    // context
                    //     .read<NewsBloc>()
                    //     .add(news_events.ReportArticle(widget.article));
                    context
                        .read<BookmarkBloc>()
                        .add(bookmark_events.RemoveBookmark(widget.article));

                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(AppStrings.reported)),
                    );

                    if (Navigator.canPop(context)) {
                      Navigator.of(context).pop();
                    }
                  } else if (value == AppStrings.copyLink) {
                    Clipboard.setData(ClipboardData(text: widget.article.url));
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(AppStrings.linkCopied)),
                    );
                  }
                },
                itemBuilder: (BuildContext context) => [
                  const PopupMenuItem(
                      value: 'Report', child: Text(AppStrings.reported)),
                  const PopupMenuItem(
                      value: AppStrings.copyLink,
                      child: Text(AppStrings.copyLink)),
                ],
              ),
            ),
          ],
        ),
        body: SingleChildScrollView(
          child: AppPagePadding(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Image.asset(
                      'assets/bbc.png',
                      width: 50,
                      height: 50,
                    ),
                    const SizedBox(width: 12),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.article.source.name,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                            color: AppColors.textColor,
                          ),
                        ),
                        Text(
                          widget.article.publishedAt,
                          style: const TextStyle(
                            fontSize: 12,
                            color: AppColors.subTextColor,
                          ),
                        ),
                      ],
                    ),
                    const Spacer(),
                    ElevatedButton(
                      onPressed: toggleFollow,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _isFollowing
                            ? AppColors.primaryColor
                            : Colors.grey.shade300,
                        padding: const EdgeInsets.symmetric(horizontal: 24),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(6),
                        ),
                      ),
                      child: Text(
                        _isFollowing ? 'Following' : 'Follow',
                        style: TextStyle(
                          color: _isFollowing
                              ? AppColors.backgroundColor
                              : AppColors.textColor,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                ClipRRect(
                  borderRadius: BorderRadius.circular(6),
                  child: widget.article.urlToImage.isNotEmpty
                      ? Image.network(
                          widget.article.urlToImage,
                          width: double.infinity,
                          height: 220,
                          fit: BoxFit.cover,
                        )
                      : Container(
                          width: double.infinity,
                          height: 220,
                          color: Colors.grey[300],
                          child: const Center(child: Text("No Image")),
                        ),
                ),
                const SizedBox(height: 16),
                Text(
                  widget.article.category ?? AppStrings.general,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: AppColors.subTextColor,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  widget.article.title,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textColor,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  widget.article.description,
                  style: const TextStyle(
                    fontSize: 16,
                    color: AppColors.textColor,
                  ),
                ),
              ],
            ),
          ),
        ),
        bottomNavigationBar: SafeArea(
          child: AppPagePadding(
            child: Container(
              color: AppColors.backgroundColor,
              child: Row(
                children: [
                  Row(
                    children: [
                      GestureDetector(
                        onTap: () {
                          setState(() => isLiked = !isLiked);
                        },
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Image.asset(
                              isLiked
                                  ? AppAssetStrings.likeIconFilled
                                  : AppAssetStrings.likeIcon,
                              width: 24,
                              height: 24,
                            ),
                            const SizedBox(height: 6),
                            Text(AppStrings.likeCount,
                                style: TextStyle(fontSize: 12)),
                          ],
                        ),
                      ),
                      const SizedBox(width: 32),
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          GestureDetector(
                            onTap: () {
                              Navigator.pushNamed(
                                  context, RoutesName.commentsPage);
                            },
                            child: Image.asset('assets/comment_icon.png',
                                width: 24, height: 24),
                          ),
                          const SizedBox(height: 6),
                          Text(AppStrings.commentCount,
                              style: TextStyle(fontSize: 12)),
                        ],
                      ),
                    ],
                  ),
                  const Spacer(),
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Builder(
                        builder: (context) {
                          final isBookmarked =
                              context.select<BookmarkBloc, bool>((bloc) {
                            final state = bloc.state;
                            if (state is BookmarkLoaded) {
                              return state.bookmarkedNews
                                  .contains(widget.article);
                            }
                            return false;
                          });
                          return GestureDetector(
                            onTap: () {
                              if (isBookmarked) {
                                context
                                    .read<BookmarkBloc>()
                                    .add(RemoveBookmark(widget.article));
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                      content: Text('Removed from bookmarks')),
                                );
                              } else {
                                context
                                    .read<BookmarkBloc>()
                                    .add(AddBookmark(widget.article));
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(content: Text('Bookmarked!')),
                                );
                              }
                            },
                            child: Image.asset(
                              isBookmarked
                                  ? 'assets/bookmark_icon.png'
                                  : 'assets/unbookmarked.png',
                              width: 24,
                              height: 24,
                            ),
                          );
                        },
                      ),
                      const SizedBox(height: 6),
                      const Text('', style: TextStyle(fontSize: 12)),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
