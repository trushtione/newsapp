import 'package:news_app/export.dart';
import 'package:news_app/features/presentation/widgets/loading_indicator.dart';
import 'package:news_app/features/presentation/blocs/search/search_event.dart'as search;

class SearchByNewsPage extends StatefulWidget {
  @override
  _SearchByNewsPageState createState() => _SearchByNewsPageState();
}

class _SearchByNewsPageState extends State<SearchByNewsPage> {
  TextEditingController searchController = TextEditingController();
  String selectedTab = 'News';

  @override
  void initState() {
    super.initState();
    context.read<SearchBloc>().add(search.FetchNews()); 

  }

  void filterNews(String query) {
    context.read<SearchBloc>().add(search.SearchNewsQuery(query));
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
          title: CustomSearchBar(
            controller: searchController,
            onChanged: filterNews,
          ),
        ),
        body: BlocBuilder<SearchBloc, SearchState>(
          builder: (context, state) {
            if (state is SearchLoading) {
              return Center(child: AppLoadingIndicator());
            }
            if (state is SearchError) {
              return Center(child: Text('Error: ${state.message}'));
            }
            if (state is SearchNewsLoaded) {
              return NotificationListener<ScrollNotification>(
                onNotification: (ScrollNotification scrollInfo) {
                  if (scrollInfo.metrics.pixels ==
                      scrollInfo.metrics.maxScrollExtent) {
                    context.read<SearchBloc>().add(search.FetchNews());
                  }
                  return false;
                },
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          _buildTab('News', () {
                            context.read<SearchBloc>().add(search.FetchNews());
                          }),
                          SizedBox(width: 20),
                          _buildTab('Topics', () {
                            Navigator.pushReplacementNamed(context, RoutesName.searchByTopicsPage);
                          }),
                          SizedBox(width: 20),
                          _buildTab('Author', () {
                            Navigator.pushReplacementNamed(context, RoutesName.searchByAuthorPage);
                          }),
                        ],
                      ),
                    ),
                    Expanded(
                      child: ListView.builder(
                        itemCount: state.articles.length,
                        itemBuilder: (context, index) {
                          final article = state.articles[index];
                          return ListTile(
                            leading: article['urlToImage'] != null
                                ? Image.network(
                                    article['urlToImage'],
                                    width: 50,
                                    height: 50,
                                    fit: BoxFit.cover,
                                  )
                                : Container(
                                    width: 50,
                                    height: 50,
                                    color: AppColors.subTextColor),
                            title: Text(
                              article['title'] ?? 'No Title',
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                            subtitle:
                                Text(article['source']['name'] ?? 'Unknown Source'),
                            trailing: Icon(Icons.more_horiz),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              );
            }
            return Container();
          },
        ),
      ),
    );
  }

  Widget _buildTab(String label, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 16,
              fontWeight:
                  selectedTab == label ? FontWeight.bold : FontWeight.normal,
              color: selectedTab == label
                  ? AppColors.primaryColor
                  : AppColors.textColor,
            ),
          ),
          if (selectedTab == label)
            Container(
              width: 30,
              height: 2,
              color: AppColors.primaryColor,
            ),
        ],
      ),
    );
  }
}
