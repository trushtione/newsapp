import 'package:news_app/core/app_strings/app_strings.dart';
import 'package:news_app/features/presentation/widgets/loading_indicator.dart';
import 'package:news_app/export.dart';
import 'package:news_app/features/presentation/blocs/search/search_event.dart';

class SearchByAuthorPage extends StatefulWidget {
  @override
  _SearchByAuthorPageState createState() => _SearchByAuthorPageState();
}

class _SearchByAuthorPageState extends State<SearchByAuthorPage> {
  TextEditingController searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    context.read<SearchBloc>().add(FetchAuthors());
    searchController.addListener(() {
      context.read<SearchBloc>().add(SearchAuthors(searchController.text));
    });
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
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
          title: CustomSearchBar(controller: searchController, onChanged: (_) {}),
        ),
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  GestureDetector(
                    onTap: () {
                      Navigator.pushReplacementNamed(context, RoutesName.searchByNewsPage);
                    },
                    child: Text(AppStrings.news,
                        style: TextStyle(fontSize: 16, color: AppColors.textColor)),
                  ),
                  const SizedBox(width: 20),
                  GestureDetector(
                    onTap: () {
                      Navigator.pushReplacementNamed(context, RoutesName.searchByTopicsPage);
                    },
                    child: Text(AppStrings.topics,
                        style: TextStyle(fontSize: 16, color: AppColors.textColor)),
                  ),
                  const SizedBox(width: 20),
                  GestureDetector(
                    onTap: () {},
                    child: Text(AppStrings.author,
                        style: TextStyle(
                          fontSize: 16,
                          color: AppColors.primaryColor,
                          fontWeight: FontWeight.bold,
                        )),
                  ),
                ],
              ),
            ),
            Expanded(
              child: BlocBuilder<SearchBloc, SearchState>(
                builder: (context, state) {
                  if (state is SearchLoading) {
                    return const Center(child: AppLoadingIndicator());
                  } else if (state is SearchAuthorsLoaded) {
                    return ListView.builder(
                      itemCount: state.authors.length,
                      itemBuilder: (context, index) {
                        final source = state.authors[index];
                        return ListTile(
                          leading: CircleAvatar(
                            backgroundImage: AssetImage(source['imagePath']),
                          ),
                          title: Text(source['name']),
                          subtitle: Text("${source['followers']} ${AppStrings.followers}"),
                          trailing: ElevatedButton(
                            onPressed: () {
                              context.read<SearchBloc>().add(ToggleFollowEvent(source['name']));
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: source['following']
                                  ? AppColors.primaryColor
                                  : AppColors.backgroundColor,
                              side: const BorderSide(color: AppColors.primaryColor),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(6),
                              ),
                            ),
                            child: Text(
                              source['following']
                                  ? AppStrings.following
                                  : AppStrings.follow,
                              style: TextStyle(
                                color: source['following']
                                    ? AppColors.backgroundColor
                                    : AppColors.primaryColor,
                              ),
                            ),
                          ),
                        );
                      },
                    );
                  } else if (state is SearchError) {
                    return Center(child: Text(state.message, style: const TextStyle(color: Colors.red)));
                  }
                  return const Center(child: Text(AppStrings.noAuthorsFound));
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
