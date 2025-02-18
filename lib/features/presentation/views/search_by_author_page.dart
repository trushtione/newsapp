import 'package:news_app/export.dart';
class search_by_author_page extends StatefulWidget {
  @override
  _searchByAuthorPageState createState() => _searchByAuthorPageState();
}

class _searchByAuthorPageState extends State<search_by_author_page> {
  String selectedTab = 'Author';
  TextEditingController searchController = TextEditingController();

  List<Map<String, dynamic>> newsSources = [
    {'name': 'BBC News', 'followers': '1.2M', 'imagePath': 'assets/bbc.png', 'following': true},
    {'name': 'CNN', 'followers': '959K', 'imagePath': 'assets/cnn.png', 'following': false},
    {'name': 'Vox', 'followers': '452K', 'imagePath': 'assets/vox.png', 'following': true},
    {'name': 'USA Today', 'followers': '325K', 'imagePath': 'assets/usa_today.png', 'following': true},
    {'name': 'CNBC', 'followers': '21K', 'imagePath': 'assets/cnbc.png', 'following': false},
    {'name': 'CNET', 'followers': '18K', 'imagePath': 'assets/cnet.png', 'following': false},
    {'name': 'MSN', 'followers': '15K', 'imagePath': 'assets/msn.png', 'following': false},
  ];

  List<Map<String, dynamic>> filteredNewsSources = [];

  @override
  void initState() {
    super.initState();
    filteredNewsSources = List.from(newsSources);
  }

  void filterNewsSources(String query) {
    setState(() {
      filteredNewsSources = newsSources
          .where((source) => source['name'].toLowerCase().contains(query.toLowerCase()))
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: CustomSearchBar(controller: searchController, onChanged: filterNewsSources),
        // title: Container(
        //   decoration: BoxDecoration(
        //     color: Colors.white,
        //     borderRadius: BorderRadius.circular(6),
        //     border: Border.all(color: Colors.grey),
        //   ),
        //   child: TextField(
        //     onChanged: filterNewsSources,
        //     decoration: InputDecoration(
        //       border: InputBorder.none,
        //       prefixIcon: Icon(Icons.search, color: Colors.grey),
        //       contentPadding: EdgeInsets.symmetric(vertical: 10, horizontal: 15),
        //     ),
        //   ),
        // ),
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
                    Navigator.push(context, MaterialPageRoute(builder: (context) => search_by_news_page()));  
                  },
                  child: Text("News", style: TextStyle(fontSize: 16, color: Colors.black)),
                ),
                SizedBox(width: 20),
                GestureDetector(
                  onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => search_by_topics_page()));  
                  },
                  child: Text("Topics", style: TextStyle(fontSize: 16, color: Colors.black)),
                ),
                SizedBox(width: 20),
                GestureDetector(
                  onTap: () {
                                },
                  child: Text("Author", style: TextStyle(fontSize: 16,  color: Colors.black)),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: filteredNewsSources.length,
              itemBuilder: (context, index) {
                final source = filteredNewsSources[index];
                return ListTile(
                  leading: CircleAvatar(
                    backgroundImage: AssetImage(source['imagePath']),
                  ),
                  title: Text(source['name']),
                  subtitle: Text("${source['followers']} Followers"),
                  trailing: ElevatedButton(
                    onPressed: () {
                      setState(() {
                        source['following'] = !source['following'];
                      });
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: source['following'] ? Color(0xFF1877F2): Colors.white,
                      side: BorderSide(color: Color(0xFF1877F2)),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(6),
                      ),
                    ),
                    child: Text(
                      source['following'] ? 'Following' : '+ Follow',
                      style: TextStyle(color: source['following'] ? Colors.white : Colors.blue),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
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
              fontWeight: selectedTab == label ? FontWeight.bold : FontWeight.normal,
              color: selectedTab == label ? Color(0xFF1877F2): Colors.black,
            ),
          ),
          if (selectedTab == label)
            Container(
              width: 30,
              height: 2,
              color: Color(0xFF1877F2),
            ),
        ],
      ),
    );
  }
}
