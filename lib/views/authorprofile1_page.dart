import 'package:flutter/material.dart';
import 'package:news_app/views/create_news_page.dart';
import 'package:news_app/views/editprofile_page.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:news_app/views/settings_page.dart';

class author_profile_page extends StatefulWidget {
  @override
  _ProfileScreenState createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<author_profile_page> {

 
  final String newsApiUrl =
      'https://newsapi.org/v2/top-headlines?country=us&category=business&apiKey=da2a7aea0ad0402a858f161a02d95372';
  final String recentApiUrl =
      'https://newsapi.org/v2/top-headlines?sources=techcrunch&apiKey=da2a7aea0ad0402a858f161a02d95372';

  
  Future<List<dynamic>> fetchNews(String apiUrl) async {
    final response = await http.get(Uri.parse(apiUrl));
    if (response.statusCode == 200) {
      final Map<String, dynamic> data = json.decode(response.body);
      return data['articles'];
    } else {
      throw Exception('Failed to load news');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        actions: [
          IconButton(
            icon: Image.asset('assets/setting.png', width: 25, height: 25, fit: BoxFit.cover,),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const SettingsPage(),
                ),
              );
            },
          ),
        ],



        // actions: [
        //   Transform.translate(
        //     offset: Offset(-40, 0),
        //     child: GestureDetector(child: Image.asset('assets/setting.png', width: 25, height: 25, fit: BoxFit.cover,),onTap: (){
        //       Navigator.push(
        //         context,
        //         MaterialPageRoute(
        //           builder: (context) => const SettingsPage(),
        //         ),
        //       );
        //     },),
        //     ),
        // ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 40,
                  backgroundImage: AssetImage('assets/Profile.png'),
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
              style: TextStyle(fontSize: 14, color: Color.fromARGB(241, 2, 2, 3)),
            ),
            SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xFF1877F2),
                      side: BorderSide(color: Color(0xFF1877F2),),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    onPressed: () {
                      Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const Editprofile_Page(),
                              ),
                            );
                    },
                    child: Text(
                      "EditProfile",
                      style: TextStyle(
                        color: Color.fromARGB(255, 216, 229, 247),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 8),
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
    
                      backgroundColor: Color(0xFF1877F2),
                      side: BorderSide(color: Color(0xFF1877F2),),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    onPressed: () {
                    },
                    child: Text(
                      "Website",
                      style: TextStyle(
                        color: Color.fromARGB(255, 221, 233, 249),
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
                  // floatingActionButton: FloatingActionButton(
                  //   onPressed: () {
      
                  //   },
                  //   backgroundColor: Theme.of(context).primaryColor,
                  //   child: Icon(Icons.add, color: Colors.white),
                  // ),
                  // floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
    
                ],
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const CreateNews_page(),
              ),
            );
          },
          backgroundColor: Theme.of(context).primaryColorDark,
          child: Icon(Icons.add, color: Colors.white),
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
          style: TextStyle(fontSize: 14, color: Colors.grey[600]),
        ),
      ],
    );
  }

  Widget _buildNewsTab(String apiUrl) {
    return FutureBuilder<List<dynamic>>(
      future: fetchNews(apiUrl),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Center(child: CircularProgressIndicator());
        } else if (snapshot.hasError) {
          return Center(child: Text('Failed to load news'));
        } else if (snapshot.hasData) {
          final articles = snapshot.data!;
          return ListView.builder(
            itemCount: articles.length,
            itemBuilder: (context, index) {
              final article = articles[index];
              return ListTile(
                contentPadding: EdgeInsets.zero,
                leading: article['urlToImage'] != null
                    ? ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.network(
                          article['urlToImage'],
                          width: 60,
                          height: 60,
                          fit: BoxFit.cover,
                        ),
                      )
                    : Container(
                        width: 60,
                        height: 60,
                        color: Colors.grey,
                        child: Icon(Icons.image, color: Colors.white),
                      ),
                title: Text(
                  article['title'] ?? 'No Title',
                  style: TextStyle(fontWeight: FontWeight.bold),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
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
