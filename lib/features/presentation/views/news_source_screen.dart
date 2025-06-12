import 'package:news_app/export.dart';
import 'package:news_app/features/presentation/widgets/loading_indicator.dart';

class NewsSourceScreen extends StatefulWidget {
  @override
  _NewsSourceScreenState createState() => _NewsSourceScreenState();
}

class _NewsSourceScreenState extends State<NewsSourceScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    context.read<NewsSourceBloc>().add(LoadNewsSources());
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      behavior: HitTestBehavior.translucent,
      child: Scaffold(
        backgroundColor: AppColors.backgroundColor,
        appBar: AppBar(
          automaticallyImplyLeading: false,
          backgroundColor: AppColors.backgroundColor,
          elevation: 0,
          scrolledUnderElevation: 0,
          surfaceTintColor: Colors.transparent,
          centerTitle: true,
          leading: IconButton(
            icon: Icon(Icons.arrow_back, color: AppColors.textColor),
            onPressed: () {
              Navigator.pop(context);
            },
          ),
          title: Text(
            AppStrings.chooseNewsSource,
            style: TextStyle(
              color: AppColors.textColor,
              fontWeight: FontWeight.bold,
            ),
          ),
          foregroundColor: AppColors.textColor,
        ),
        body: SafeArea(
          child: AppPagePadding(
            child: Column(
              children: [
                CustomSearchBar(
                  controller: _searchController,
                  onChanged: (value) {
                    context
                        .read<NewsSourceBloc>()
                        .add(FilterNewsSources(value));
                  },
                ),
                const SizedBox(height: 16),
                Expanded(
                  child: BlocBuilder<NewsSourceBloc, NewsSourceState>(
                    builder: (context, state) {
                      if (state is NewsSourceLoaded) {
                        return GridView.builder(
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 3,
                            crossAxisSpacing: 8.0,
                            mainAxisSpacing: 8.0,
                            childAspectRatio: 0.8,
                          ),
                          itemCount: state.newsSources.length,
                          itemBuilder: (context, index) {
                            final source = state.newsSources[index];
                            return Column(
                              children: [
                                Expanded(
                                  child: Container(
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(6.0),
                                      color: AppColors.backgroundColor,
                                    ),
                                    child: Center(
                                      child: Image.asset(
                                        source['icon'],
                                        fit: BoxFit.cover,
                                        height: 80,
                                        width: 80,
                                      ),
                                    ),
                                  ),
                                ),
                                SizedBox(height: 8.0),
                                Text(
                                  source['name'],
                                  style: TextStyle(fontSize: 14.0),
                                  textAlign: TextAlign.center,
                                ),
                                SizedBox(height: 8.0),
                                ElevatedButton(
                                  onPressed: () {
                                    final currentSearch =
                                        _searchController.text;
                                    final bloc = context.read<NewsSourceBloc>();
                                    bloc.add(ToggleFollow(source['name']));
                                    if (currentSearch.isNotEmpty) {
                                      bloc.add(
                                          FilterNewsSources(currentSearch));
                                    }
                                  },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: source['isFollowing']
                                        ? AppColors.primaryColor
                                        : AppColors.backgroundColor,
                                    foregroundColor: source['isFollowing']
                                        ? AppColors.backgroundColor
                                        : AppColors.primaryColor,
                                    fixedSize: Size(90, 32),
                                    padding: EdgeInsets.zero,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(6),
                                      side: BorderSide(
                                        color: source['isFollowing']
                                            ? AppColors.primaryColor
                                            : AppColors.primaryColor,
                                        width: 1.0,
                                      ),
                                    ),
                                  ),
                                  child: Text(
                                    source['isFollowing']
                                        ? AppStrings.following
                                        : AppStrings.follow,
                                    style: TextStyle(fontSize: 12.0),
                                    textAlign: TextAlign.center,
                                  ),
                                ),
                              ],
                            );
                          },
                        );
                      }
                      return Center(child: AppLoadingIndicator());
                    },
                  ),
                ),
                CustomButton(
                    text: AppStrings.next,
                    onPressed: () {
                      Navigator.pushNamed(
                          context, RoutesName.fillProfileScreen);
                    }),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
