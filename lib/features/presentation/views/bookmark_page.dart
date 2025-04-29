import 'package:news_app/export.dart';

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
        appBar: AppBar(
          automaticallyImplyLeading: false,
          backgroundColor: Colors.white,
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
                    return const Center(child: CircularProgressIndicator());
                  } else if (state is BookmarkLoaded) {
                    return AppPagePadding(
                      child: ListView.builder(
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8.0),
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
                      return const Center(child: CircularProgressIndicator());
                    } else if (state is BookmarkLoaded) {
                      return ListView.builder(
                        padding: const EdgeInsets.symmetric(horizontal: 0.0),
>>>>>>> 6d4e851833d68f778da3f70b75949c0f87483183
                        itemCount: state.bookmarkedNews.length,
                        itemBuilder: (context, index) {
                          final news = state.bookmarkedNews[index];
                          return _buildBookmarkCard(context, news);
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
      ),
    );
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
      child: Card(
        color: AppColors.backgroundColor,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 0, vertical: 0.0),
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
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            news['source']['name'] ?? AppStrings.unknownSource,
                            style: const TextStyle(
                              fontSize: 12,
                              color: Colors.grey,
                            ),
                          ),
                        ),
                        const Text(
                          '14m ago',
                          style: TextStyle(fontSize: 12, color: Colors.grey),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      news['title'] ?? AppStrings.noTitleAvailable,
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
      ),
    );
  }
}
