import 'package:news_app/export.dart';
import 'package:news_app/core/app_strings/app_strings.dart';
import 'package:news_app/core/app_strings/app_asset_strings.dart';

class BookmarkPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => BookmarkBloc()..add(FetchBookmarkedNews()),
      child: BookmarkView(),
    );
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
<<<<<<< HEAD
       body: SafeArea(
          child: AppPagePadding( 
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Bookmark',
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: 28,
                  ),
                ),
                const SizedBox(height: 16), 

                CustomSearchBar(
                  controller: searchController,
                  onChanged: (query) {
                    if (query.isEmpty) {
                      context.read<BookmarkBloc>().add(FetchBookmarkedNews());
                    } else {
                      context.read<BookmarkBloc>().add(SearchBookmarkedNews(query));
                    }
                  },
                ),
                const SizedBox(height: 16),

=======
        appBar: AppBar(
          automaticallyImplyLeading: false,
          backgroundColor: Colors.white,
          centerTitle: true,
          title: Text(
            AppStrings.bookmark,
            style: TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.bold,
              fontSize: 28,
            ),
          ),
        ),
        body: Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 12.0),
              child: CustomSearchBar(
                controller: searchController,
                onChanged: (query) {
                  if (query.isEmpty) {
                    context.read<BookmarkBloc>().add(FetchBookmarkedNews());
                  } else {
                    context
                        .read<BookmarkBloc>()
                        .add(SearchBookmarkedNews(query));
                  }
                },
              ),
            ),
>>>>>>> a14ac6982e203076df8cdbe2bfc03de29c9ea0de
            Expanded(
              child: BlocBuilder<BookmarkBloc, BookmarkState>(
                builder: (context, state) {
                  if (state is BookmarkLoading) {
                    return const Center(child: CircularProgressIndicator());
                  } else if (state is BookmarkLoaded) {
                    return ListView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 4.0),
                      itemCount: state.bookmarkedNews.length,
                      itemBuilder: (context, index) {
                        final news = state.bookmarkedNews[index];
                        return _buildBookmarkCard(context, news);
                      },
                    );
                  } else if (state is BookmarkError) {
                    return Center(
                      child: Text(state.message,
                          style:
                              const TextStyle(fontSize: 18, color: Colors.red)),
                    );
                  }
                  return const Center(child: Text(AppStrings.noBookmarksAvailable));
                },
              ),
            ),
          ],
        ),
      ),
    ),),);
  }

  Widget _buildBookmarkCard(BuildContext context, dynamic news) {
    return GestureDetector(
      onTap: () {
        NewsArticle article = NewsArticle.fromMap(news);
        Navigator.pushNamed(
          context,
          RoutesName.newsScreen,
          arguments: article,
        );
      },
<<<<<<< HEAD
      child: Card(
        color: AppColors.backgroundColor,
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(6),
                image: DecorationImage(
                  image: NetworkImage(
                    news['urlToImage'] ?? 'https://via.placeholder.com/150',
=======
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 6.0, vertical: 8.0),
        child: Card(
          color: AppColors.backgroundColor,
          elevation: 2,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(6),
                    image: DecorationImage(
                      image: NetworkImage(
                        news['urlToImage'] ?? AppAssetStrings.placeholderImage,
                      ),
                      fit: BoxFit.cover,
                    ),
>>>>>>> a14ac6982e203076df8cdbe2bfc03de29c9ea0de
                  ),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
<<<<<<< HEAD
                      Text(
                        news['source']['name'] ?? 'Unknown Source',
=======
                      Row(
                        children: [
                          Text(
                            news['source']['name'] ?? AppStrings.unknownSource,
                            style: const TextStyle(
                              fontSize: 12,
                              color: Colors.grey,
                            ),
                          ),
                          const Spacer(),
                          Text(
                            AppStrings.timeAgo,
                            style: TextStyle(fontSize: 12, color: Colors.grey),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        news['title'] ?? AppStrings.noTitleAvailable,
>>>>>>> a14ac6982e203076df8cdbe2bfc03de29c9ea0de
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.grey,
                        ),
                      ),
<<<<<<< HEAD
                      const Spacer(),
                      const Text(
                        '14m ago',
                        style: TextStyle(fontSize: 12, color: Colors.grey),
=======
                      const SizedBox(height: 8),
                      Align(
                        alignment: Alignment.centerRight,
                        child: IconButton(
                          icon: const Icon(Icons.more_vert),
                          onPressed: () {
                            print(AppStrings.moreOptions);
                          },
                        ),
>>>>>>> a14ac6982e203076df8cdbe2bfc03de29c9ea0de
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    news['title'] ?? 'No Title Available',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 8),
                  Align(
                    alignment: Alignment.centerRight,
                    child: IconButton(
                      icon: const Icon(Icons.more_vert),
                      onPressed: () {
                        print('More options clicked');
                      },
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
