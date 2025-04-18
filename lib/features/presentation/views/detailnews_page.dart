import 'package:news_app/export.dart';
import 'package:news_app/features/presentation/blocs/details/details_event.dart';
import 'package:news_app/features/presentation/blocs/details/details_state.dart';
import 'package:news_app/features/presentation/blocs/details/details_bloc.dart';

class NewsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => DetailsBloc()..add(FetchDetails()),
      child: GestureDetector(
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
                onPressed: () {
                  Navigator.pop(context);
                },
              ),
            ),
            actions: [
              IconButton(
                icon: Image.asset('assets/details_share.png'),
                onPressed: () {},
              ),
              Padding(
                padding: const EdgeInsets.only(right: 16.0),
                child: IconButton(
                  icon: Image.asset('assets/three.png'),
                  onPressed: () {},
                ),
              ),
            ],
          ),
          body: BlocBuilder<DetailsBloc, DetailsState>(
            builder: (context, state) {
              if (state is DetailsLoading) {
                return Center(child: CircularProgressIndicator());
              } else if (state is DetailsLoaded) {
                return SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(32, 0, 32, 0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Image.asset(
                              'assets/bbcnews.png',
                              width: 50,
                              height: 50,
                            ),
                            const SizedBox(width: 12),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'BBC News',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14,
                                    color: AppColors.textColor,
                                  ),
                                ),
                                const Text(
                                  '14m ago',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: AppColors.subTextColor,
                                  ),
                                ),
                              ],
                            ),
                            const Spacer(),
                            ElevatedButton(
                              onPressed: () {},
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.primaryColor,
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 24),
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
                          child: Image.asset(
                            'assets/dummy_news.png',
                            width: double.infinity,
                            height: 220,
                            fit: BoxFit.cover,
                          ),
                        ),
                        const SizedBox(height: 16),
                        const Text(
                          'Europe',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: AppColors.subTextColor,
                          ),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          "Ukraine's President Zelensky to BBC: Blood money being paid for Russian oil",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: AppColors.textColor,
                          ),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'Ukrainian President Volodymyr Zelensky has accused European '
                          'countries that continue to buy Russian oil of "earning their money '
                          'in other people’s blood".',
                          style: TextStyle(
                            fontSize: 16,
                            color: AppColors.textColor,
                          ),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'In an interview with the BBC, President Zelensky singled out '
                          'Germany and Hungary, accusing them of blocking efforts to embargo '
                          'energy sales, from which Russia stands to make up to £250bn '
                          '(\$326bn) this year.',
                          style: TextStyle(
                            fontSize: 16,
                            color: AppColors.textColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              } else if (state is DetailsError) {
                return Center(child: Text('Error: ${state.message}'));
              }
              return Center(child: Text('No data available'));
            },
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
                        onPressed: () {},
                      ),
                      Text('24.5k'),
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
                      Text('1k'),
                    ],
                  ),
                  IconButton(
                    icon: Image.asset('assets/bookmark_icon.png'),
                    onPressed: () {
                      Navigator.pushReplacementNamed(
                          context, RoutesName.bookmarkPage);
                    },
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
