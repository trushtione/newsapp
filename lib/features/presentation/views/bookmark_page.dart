import 'package:news_app/export.dart';

class BookmarkPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: AppBar(
        backgroundColor: AppColors.backgroundColor,
        title: const Text(
          'Bookmark',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 30,
          ),
        ),
      ),
      body: Column(
        children: [
          CustomSearchBar(
              controller: SearchController(),
              onChanged: (query) {
                context.read<BookmarkBloc>().add(SearchBookmarkedNews(query));
              }),
          Expanded(
            child: BlocBuilder<BookmarkBloc, BookmarkState>(
              builder: (context, state) {
                if (state is BookmarkLoading) {
                  return const Center(child: CircularProgressIndicator());
                } else if (state is BookmarkError) {
                  return Center(child: Text(state.message));
                } else if (state is BookmarkLoaded) {
                  return state.filteredBookmarks.isEmpty
                      ? const Center(
                          child: Text(
                            'No bookmarks available',
                            style: TextStyle(fontSize: 18, color: AppColors.lightGrey),
                          ),
                        )
                      : ListView.builder(
                          itemCount: state.filteredBookmarks.length,
                          itemBuilder: (context, index) {
                            final news = state.filteredBookmarks[index];
                            return _buildBookmarkCard(news);
                          },
                        );
                }
                return Container();
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBookmarkCard(dynamic news) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Card(
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  image: DecorationImage(
                    image: NetworkImage(
                      news['urlToImage'] ?? 'https://via.placeholder.com/150',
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
                        Text(
                          news['source']['name'] ?? 'Unknown Source',
                          style: const TextStyle(
                            fontSize: 12,
                            color: AppColors.lightGrey,
                          ),
                        ),
                        const Spacer(),
                        const Text(
                          '14m ago',
                          style: TextStyle(fontSize: 12, color: AppColors.lightGrey),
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
      ),
    );
  }
}
