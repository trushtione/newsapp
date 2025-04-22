import 'package:news_app/export.dart';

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
          centerTitle: true,
          leading: Padding(
            padding: const EdgeInsets.only(left: 26.0),
            child: IconButton(
              icon: Icon(Icons.arrow_back, color: Colors.black),
              onPressed: () {
                Navigator.pop(context);
              },
            ),
          ),
          title: Text(
            'Choose your News Sources',
            style: TextStyle(
              color: AppColors.textColor,
              fontWeight: FontWeight.bold,
            ),
          ),
          foregroundColor: AppColors.textColor,
        ),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 14.0),
                  child: CustomSearchBar(
                    controller: _searchController,
                    onChanged: (value) {
                      context
                          .read<NewsSourceBloc>()
                          .add(FilterNewsSources(value));
                    },
                  ),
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
                                    context
                                        .read<NewsSourceBloc>()
                                        .add(ToggleFollow(source['name']));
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
                                        ? 'Following'
                                        : 'Follow',
                                    style: TextStyle(fontSize: 12.0),
                                    textAlign: TextAlign.center,
                                  ),
                                ),
                              ],
                            );
                          },
                        );
                      }
                      return Center(child: CircularProgressIndicator());
                    },
                  ),
                ),
                SizedBox(height: 20),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 14.0),
                  child: CustomButton(
                      text: "Next",
                      onPressed: () {
                        Navigator.pushNamed(
                            context, RoutesName.fillProfileScreen);
                      }),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

