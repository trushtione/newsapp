import 'package:news_app/export.dart';
import 'package:news_app/features/presentation/widgets/loading_indicator.dart';

class BookmarkPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BookmarkView();
  }
}

class BookmarkView extends StatelessWidget {
  final TextEditingController searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      behavior: HitTestBehavior.translucent,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          automaticallyImplyLeading: false,
          backgroundColor: Colors.white,
          elevation: 0,
          scrolledUnderElevation: 0,
          centerTitle: true,
          title: Text(
            AppStrings.bookmark,
            style: const TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.bold,
              fontSize: 28,
            ),
          ),
        ),
        body: Column(
          children: [
            AppPagePadding(
              child: CustomSearchBar(
                controller: searchController,
                onChanged: (query) {
                  if (query.isEmpty) {
                    context.read<BookmarkBloc>().add(FetchBookmarkedNews());
                  } else {
                    context.read<BookmarkBloc>().add(SearchBookmarkedNews(query));
                  }
                },
              ),
            ),
            Expanded(
              child: BlocBuilder<BookmarkBloc, BookmarkState>(
                builder: (context, state) {
                  if (state is BookmarkLoading) {
                    return const AppLoadingIndicator();
                  } else if (state is BookmarkLoaded) {
                    return AppPagePadding(
                      child: ListView.builder(
                        itemCount: state.bookmarkedNews.length,
                        itemBuilder: (context, index) {
                          final article = state.bookmarkedNews[index];
                          return _buildBookmarkCard(context, article);
                        },
                      ),
                    );
                  } else if (state is BookmarkError) {
                    return Center(
                      child: Text(
                        state.message,
                        style: const TextStyle(fontSize: 18, color: Colors.red),
                      ),
                    );
                  }
                  return const Center(
                    child: Text(AppStrings.noBookmarksAvailable),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBookmarkCard(BuildContext context, NewsArticle article) {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(
          context,
          RoutesName.newsScreen,
          arguments: article,
        );
      },
      child: Card(
        color: AppColors.backgroundColor,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(6),
                  image: article.urlToImage.isNotEmpty
                      ? DecorationImage(
                          image: NetworkImage(article.urlToImage),
                          fit: BoxFit.cover,
                        )
                      : null,
                  color: article.urlToImage.isNotEmpty ? null : Colors.grey[300],
                ),
                child: article.urlToImage.isNotEmpty
                    ? null
                    : const Icon(Icons.image_not_supported),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(
                    minHeight: 100,
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Flexible(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Text(
                                    article.source.name,
                                    style: const TextStyle(
                                      fontSize: 12,
                                      color: Colors.grey,
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                Text(
                                  article.publishedTime ?? '',
                                  style: const TextStyle(fontSize: 12, color: Colors.grey),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Text(
                              article.title,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          PopupMenuButton<String>(
                            icon: const Icon(Icons.more_horiz),
                            onSelected: (value) {
                              if (value == 'remove') {
                                context.read<BookmarkBloc>().add(RemoveBookmark(article));
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(content: Text('Removed from bookmarks')),
                                );
                              }
                            },
                            itemBuilder: (context) => [
                              const PopupMenuItem(
                                value: 'remove',
                                child: Text('Remove from bookmark'),
                              ),
                            ],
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
  }
}
