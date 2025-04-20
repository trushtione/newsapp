import 'package:news_app/export.dart'; 

class NewsScreen extends StatelessWidget {
  final NewsArticle article;

  const NewsScreen({Key? key, required this.article}) : super(key: key);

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
            padding: const EdgeInsets.only(left: 18.0),
            child: IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: () => Navigator.pop(context),
            ),
          ),
          actions: [
            IconButton(
              icon: Image.asset('assets/details_share.png'),
              onPressed: () {
              },
            ),
            Padding(
              padding: const EdgeInsets.only(right: 16.0),
              child: IconButton(
                icon: Image.asset('assets/three.png'),
                onPressed: () {
                },
              ),
            ),
          ],
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(32, 0, 32, 0),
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
                          article.source.name,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                            color: AppColors.textColor,
                          ),
                        ),
                        Text(
                          article.publishedAt,
                          style: const TextStyle(
                            fontSize: 12,
                            color: AppColors.subTextColor,
                          ),
                        ),
                      ],
                    ),
                    const Spacer(),
                    ElevatedButton(
                      onPressed: () {
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primaryColor,
                        padding: const EdgeInsets.symmetric(horizontal: 24),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(6),
                        ),
                      ),
                      child: const Text(
                        'Following',
                        style: TextStyle(
                          color: AppColors.backgroundColor,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                ClipRRect(
                  borderRadius: BorderRadius.circular(6),
                  child: article.urlToImage.isNotEmpty
                      ? Image.network(
                          article.urlToImage,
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
                  article.category ?? "General",
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: AppColors.subTextColor,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  article.title,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textColor,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  article.description,
                  style: const TextStyle(
                    fontSize: 16,
                    color: AppColors.textColor,
                  ),
                ),
              ],
            ),
          ),
        ),
        bottomNavigationBar: BottomAppBar(
          color: AppColors.backgroundColor,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(10, 8, 10, 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    IconButton(
                      icon: Image.asset('assets/like_icon.png'),
                      onPressed: () {
                      },
                    ),
                    const Text('24.5k'),
                  ],
                ),
                Row(
                  children: [
                    IconButton(
                      icon: Image.asset('assets/comment_icon.png'),
                      onPressed: () {
                        Navigator.pushNamed(context, RoutesName.commentsPage);
                      },
                    ),
                    const Text('1k'),
                  ],
                ),
                IconButton(
                  icon: Image.asset('assets/bookmark_icon.png'),
                  onPressed: () {
                    Navigator.pushReplacementNamed(
                      context,
                      RoutesName.bookmarkPage,
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
