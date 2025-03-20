import 'package:news_app/export.dart';
import 'package:news_app/features/presentation/blocs/author/author_event.dart';
import 'package:news_app/features/presentation/blocs/author/author_state.dart';

class AuthorProfilePage extends StatefulWidget {
  @override
  _AuthorProfilePageState createState() => _AuthorProfilePageState();
}

class _AuthorProfilePageState extends State<AuthorProfilePage> {
  bool isFollowing = false;
  @override
  void initState() {
    super.initState();
    context.read<AuthorProfileBloc>().add(FetchAuthorNews());
    context.read<AuthorProfileBloc>().add(FetchRecentNews());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: Text("Profile"),
        actions: [
          IconButton(
            icon: Image.asset('assets/setting.png',
                width: 25, height: 25, fit: BoxFit.cover),
            onPressed: () {
              Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => const SettingsPage()));
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 40,
                  backgroundImage: AssetImage('assets/author.png'),
                ),
                SizedBox(width: 16),
                Expanded(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _buildStat("2156", "Followers"),
                      _buildStat("560K", "Following"),
                      _buildStat("23", "News"),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: 16),
            Text(
              "Wilson Franci",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Text(
              "Lorem Ipsum is simply dummy text of the printing and typesetting industry.",
              style: TextStyle(fontSize: 14, color: AppColors.textColor),
            ),
            SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      backgroundColor: AppColors.primaryColor, 
                      side: BorderSide(
                        color: AppColors.primaryColor,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    onPressed: () {},
                    child: Text(
                      "Website",
                      style: TextStyle(
                        color: AppColors.backgroundColor,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 8),
                Expanded(
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      backgroundColor: AppColors.primaryColor, 
                      side: BorderSide(
                        color: AppColors.primaryColor,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    onPressed: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const EditprofilePage()));
                    },
                    child: Text(
                      "EditProfile",
                      style: TextStyle(
                        color: AppColors.backgroundColor,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 16),
            DefaultTabController(
              length: 2,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TabBar(
                    labelColor: Theme.of(context).primaryColor,
                    unselectedLabelColor: AppColors.lightGrey,
                    indicatorColor: Theme.of(context).primaryColor,
                    tabs: [
                      Tab(text: "News"),
                      Tab(text: "Recent"),
                    ],
                  ),
                  SizedBox(
                    height: 400,
                    child: TabBarView(
                      children: [
                        _buildNewsTab(FetchAuthorNews()),
                        _buildNewsTab(FetchRecentNews()),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(context,
              MaterialPageRoute(builder: (context) => const CreateNewsPage()));
        },
        backgroundColor: Theme.of(context).primaryColorDark,
        child: Icon(Icons.add, color: AppColors.backgroundColor),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
    );
  }

  Widget _buildStat(String count, String label) {
    return Column(
      children: [
        Text(
          count,
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(fontSize: 14, color: AppColors.lightGrey),
        ),
      ],
    );
  }

  Widget _buildNewsTab(AuthorProfileEvent event) {
    return BlocBuilder<AuthorProfileBloc, AuthorProfileState>(
      builder: (context, state) {
        if (state is AuthorProfileLoading)
          return Center(child: CircularProgressIndicator());
        if (state is AuthorProfileError)
          return Center(child: Text('Failed to load news: ${state.message}'));
        if (state is AuthorProfileLoaded) {
          return ListView.builder(
            itemCount: state.articles.length,
            itemBuilder: (context, index) {
              final article = state.articles[index];
              return ListTile(
                leading: article['urlToImage'] != null
                    ? Image.network(article['urlToImage'],
                        width: 80, height: 80, fit: BoxFit.cover)
                    : Icon(Icons.image_not_supported,
                        size: 50, color: Colors.grey),
                title: Text(article['title'] ?? 'No Title'),
              );
            },
          );
        }
        return Center(child: Text('No articles available'));
      },
    );
  }
}
