import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/features/presentation/views/create_news_page.dart';
import 'package:news_app/features/presentation/views/editprofile_page.dart';
import 'package:news_app/features/presentation/views/settings_page.dart';
import 'package:news_app/features/presentation/blocs/article_list/remote_article_bloc.dart';
import 'package:news_app/features/presentation/blocs/article_list/remote_article_event.dart';
import 'package:news_app/features/presentation/blocs/article_list/remote_article_state.dart';

class author_profile_page extends StatefulWidget {
  @override
  _AuthorProfilePageState createState() => _AuthorProfilePageState();
}

class _AuthorProfilePageState extends State<author_profile_page> {
  final String newsApiUrl =
      'https://newsapi.org/v2/top-headlines?country=us&category=business&apiKey=da2a7aea0ad0402a858f161a02d95372';
  final String recentApiUrl =
      'https://newsapi.org/v2/top-headlines?sources=techcrunch&apiKey=da2a7aea0ad0402a858f161a02d95372';

  @override
  void initState() {
    super.initState();
    context.read<NewsBloc>().add(FetchNews(newsApiUrl));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            icon: Image.asset('assets/setting.png', width: 25, height: 25, fit: BoxFit.cover),
            onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (context) => const SettingsPage()));
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildProfileHeader(),
            SizedBox(height: 16),
            DefaultTabController(
              length: 2,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TabBar(
                    labelColor: Theme.of(context).primaryColor,
                    unselectedLabelColor: Colors.grey,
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
                        _buildNewsTab(newsApiUrl),
                        _buildNewsTab(recentApiUrl),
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
          Navigator.push(context, MaterialPageRoute(builder: (context) => const CreateNews_page()));
        },
        backgroundColor: Theme.of(context).primaryColorDark,
        child: Icon(Icons.add, color: Colors.white),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
    );
  }

  Widget _buildProfileHeader() {
    return Row(
      children: [
        CircleAvatar(radius: 40, backgroundImage: AssetImage('assets/Profile.png')),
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
    );
  }

  Widget _buildStat(String count, String label) {
    return Column(
      children: [
        Text(count, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        SizedBox(height: 4),
        Text(label, style: TextStyle(fontSize: 14, color: Colors.grey[600])),
      ],
    );
  }

  Widget _buildNewsTab(String apiUrl) {
    return BlocBuilder<NewsBloc, NewsState>(
      builder: (context, state) {
        if (state is NewsLoading) {
          return Center(child: CircularProgressIndicator());
        } else if (state is NewsError) {
          return Center(child: Text(state.message));
        } else if (state is NewsLoaded) {
          final articles = state.articles;
          return ListView.builder(
            itemCount: articles.length,
            itemBuilder: (context, index) {
              final article = articles[index];
              return ListTile(
                contentPadding: EdgeInsets.zero,
                leading: article['urlToImage'] != null
                    ? ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.network(article['urlToImage'], width: 60, height: 60, fit: BoxFit.cover),
                      )
                    : Container(width: 60, height: 60, color: Colors.grey, child: Icon(Icons.image, color: Colors.white)),
                title: Text(article['title'] ?? 'No Title', style: TextStyle(fontWeight: FontWeight.bold), maxLines: 2, overflow: TextOverflow.ellipsis),
                subtitle: Text(article['source']['name'] ?? 'Unknown Source'),
                trailing: Icon(Icons.more_vert),
              );
            },
          );
        } else {
          return Center(child: Text('No articles available'));
        }
      },
    );
  }
}
