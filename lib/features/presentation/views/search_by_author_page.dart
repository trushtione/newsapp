import 'package:news_app/export.dart';

class SearchByAuthorPage extends StatefulWidget {
  @override
  _searchByAuthorPageState createState() => _searchByAuthorPageState();
}

class _searchByAuthorPageState extends State<SearchByAuthorPage> {
  String selectedTab = 'Author';
  TextEditingController searchController = TextEditingController();

  List<Map<String, dynamic>> newsSources = [
    {
      'name': 'BBC News',
      'followers': '1.2M',
      'imagePath': 'assets/bbc.png',
      'following': true
    },
    {
      'name': 'CNN',
      'followers': '959K',
      'imagePath': 'assets/cnn.png',
      'following': false
    },
    {
      'name': 'Vox',
      'followers': '452K',
      'imagePath': 'assets/vox.png',
      'following': true
    },
    {
      'name': 'USA Today',
      'followers': '325K',
      'imagePath': 'assets/usa_today.png',
      'following': true
    },
    {
      'name': 'CNBC',
      'followers': '21K',
      'imagePath': 'assets/cnbc.png',
      'following': false
    },
    {
      'name': 'CNET',
      'followers': '18K',
      'imagePath': 'assets/cnet.png',
      'following': false
    },
    {
      'name': 'MSN',
      'followers': '15K',
      'imagePath': 'assets/msn.png',
      'following': false
    },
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
          .where((source) =>
              source['name'].toLowerCase().contains(query.toLowerCase()))
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: AppBar(
        backgroundColor: AppColors.backgroundColor,
        title: CustomSearchBar(
            controller: searchController, onChanged: filterNewsSources),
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
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => SearchByNewsPage()));
                  },
                  child: Text("News",
                      style: TextStyle(fontSize: 16, color: AppColors.textColor)),
                ),
                SizedBox(width: 20),
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => SearchByTopicsPage()));
                  },
                  child: Text("Topics",
                      style: TextStyle(fontSize: 16, color: AppColors.textColor)),
                ),
                SizedBox(width: 20),
                GestureDetector(
                  onTap: () {},
                  child: Text("Author",
                      style: TextStyle(fontSize: 16, color: AppColors.textColor)),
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
                      backgroundColor: source['following']
                          ? AppColors.primaryColor
                          : AppColors.backgroundColor,
                      side: BorderSide(color: AppColors.primaryColor),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(6),
                      ),
                    ),
                    child: Text(
                      source['following'] ? 'Following' : '+ Follow',
                      style: TextStyle(
                          color:
                              source['following'] ? AppColors.backgroundColor : AppColors.primaryColor),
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
              fontWeight:
                  selectedTab == label ? FontWeight.bold : FontWeight.normal,
              color: selectedTab == label ? AppColors.primaryColor : AppColors.textColor,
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
