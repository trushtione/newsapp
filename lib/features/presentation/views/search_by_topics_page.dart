import 'package:news_app/export.dart';
import 'package:news_app/features/presentation/blocs/search/search_event.dart';
class SearchByTopicsPage extends StatelessWidget {
  const SearchByTopicsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          SearchBloc(SearchRepository())..add(LoadTopics()),
      child: SearchByTopicsView(),
    );
  }
}

class SearchByTopicsView extends StatefulWidget {
  @override
  State<SearchByTopicsView> createState() => _SearchByTopicsViewState();
}

class _SearchByTopicsViewState extends State<SearchByTopicsView> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _searchController.addListener(
        () => context.read<SearchBloc>().add(SearchTopics(_searchController.text)));
  }

  @override
  void dispose() {
    _searchController.dispose();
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
          title: CustomSearchBar(
              controller: _searchController,
              onChanged: (query) => context.read<SearchBloc>().add(SearchTopics(query))),
        ),
        body: BlocBuilder<SearchBloc, SearchState>(
          builder: (context, state) {
            if (state is SearchLoading && state.isLoading) {
              return Center(child: CircularProgressIndicator());
            }
            if (state is SearchTopicsLoaded) { 
            return Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _buildTab(context, "News", SearchByNewsPage()),
                      SizedBox(width: 20),
                      _buildTab(context, "Topics", SearchByTopicsPage()),
                      SizedBox(width: 20),
                      _buildTab(context, "Author", SearchByAuthorPage()),
                    ],
                  ),
                ),
                Expanded(
                  child: ListView.builder(
                    itemCount: state.filteredTopics.length,
                    itemBuilder: (context, index) {
                      String title = state.filteredTopics[index]["title"];
                      return ListTile(
                        leading: Image.asset(state.filteredTopics[index]["image"],
                            width: 70, height: 70, fit: BoxFit.cover),
                        title: Text(title, style: TextStyle(fontWeight: FontWeight.bold)),
                        subtitle: Text(state.filteredTopics[index]["description"]),
                        trailing: ElevatedButton(
                          onPressed: () => context.read<SearchBloc>().add(ToggleSaveTopic(title)),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: (state.savedStates[title] == true)
                                ? AppColors.primaryColor
                                : AppColors.backgroundColor,
                            foregroundColor: (state.savedStates[title] == true)
                                ? AppColors.backgroundColor
                                : AppColors.primaryColor,
                            side: BorderSide(color: AppColors.primaryColor),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                          ),
                          child: Text(state.savedStates[title] == true ? "Saved" : "Save"),
                        ),
                      );
                    },
                  ),
                ),
              ],
            );
          }
          return Center(child: Text("No data available"));
          },
        ),
      ),
    );
  }

  Widget _buildTab(BuildContext context, String label, Widget page) {
    return GestureDetector(
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => page)),
      child: Text(label, style: TextStyle(fontSize: 16, color: AppColors.textColor)),
    );
  }
}
