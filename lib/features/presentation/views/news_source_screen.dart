import 'package:news_app/export.dart';
import 'package:news_app/features/presentation/blocs/news_sources/news_source_bloc.dart';

class NewsSourceScreen extends StatefulWidget {
  @override
  _NewsSourceScreenState createState() => _NewsSourceScreenState();
}

class _NewsSourceScreenState extends State<NewsSourceScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _searchController.addListener(() {
      context
          .read<NewsSourceBloc>()
          .add(FilterNewsSources(_searchController.text));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: AppBar(
        title: Row(
          children: [
            IconButton(
              icon: Icon(Icons.arrow_back, color: Colors.black),
              onPressed: () {
                Navigator.pop(context);
              },
            ),
            SizedBox(width: 8),
            Text('Choose your News Sources'),
          ],
        ),
        backgroundColor: AppColors.backgroundColor,
        foregroundColor: AppColors.textColor,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Container(
              decoration: BoxDecoration(
                color: AppColors.lightGrey,
                borderRadius: BorderRadius.circular(8.0),
              ),
              child: TextField(
                controller: _searchController,
                decoration: InputDecoration(
                  hintText: 'Search',
                  suffixIcon: Icon(Icons.search, color: AppColors.textColor),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8.0),
                    borderSide: BorderSide(color: AppColors.lightGrey),
                  ),
                  filled: true,
                  fillColor: AppColors.backgroundColor,
                ),
              ),
            ),
          ),
          Expanded(
            child: BlocBuilder<NewsSourceBloc, NewsSourceState>(
              builder: (context, state) {
                if (state is NewsSourceLoaded) {
                  return GridView.builder(
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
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
                                borderRadius: BorderRadius.circular(8.0),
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
                              minimumSize: Size(80, 30),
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
                              source['isFollowing'] ? 'Following' : 'Follow',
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
            padding: const EdgeInsets.all(20.0),
            child: CustomButton(
                text: "Next",
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => FillProfileScreen(),
                    ),
                  );
                }),
          )
        ],
      ),
    );
  }
}
