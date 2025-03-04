import 'package:news_app/export.dart';

class SearchByTopicsPage extends StatefulWidget {
  const SearchByTopicsPage({super.key});

  @override
  State<SearchByTopicsPage> createState() => _SearchByTopicsPageState();
}

class _SearchByTopicsPageState extends State<SearchByTopicsPage> {
  final TextEditingController _searchController = TextEditingController();
  List<Map<String, dynamic>> filteredTopics = [];
  final List<Map<String, dynamic>> topics = [
    {
      "title": "Health",
      "description": "View the latest health news...",
      "image": "assets/health.png"
    },
    {
      "title": "Technology",
      "description": "The latest tech news...",
      "image": "assets/technology.png"
    },
    {
      "title": "Art",
      "description": "The Art Newspaper...",
      "image": "assets/art.png"
    },
    {
      "title": "Politics",
      "description": "Opinion and analysis...",
      "image": "assets/politics.png"
    },
    {
      "title": "Sport",
      "description": "Sports news and live coverage...",
      "image": "assets/sport.png"
    },
    {
      "title": "Travel",
      "description": "The latest travel news...",
      "image": "assets/travel.png"
    },
    {
      "title": "Money",
      "description": "Breaking financial news...",
      "image": "assets/money.png"
    },
  ];

  Map<String, bool> savedStates = {};

  @override
  void initState() {
    super.initState();
    _loadSavedStates();
    filteredTopics = List.from(topics);
    _searchController.addListener(() => _filterTopics(_searchController.text));
  }

  Future<void> _loadSavedStates() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      for (var topic in topics) {
        savedStates[topic["title"]] = prefs.getBool(topic["title"]) ?? false;
      }
    });
  }

  Future<void> toggleSave(String title) async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      savedStates[title] = !(savedStates[title] ?? false);
      prefs.setBool(title, savedStates[title]!);
    });
  }

  void _filterTopics(String query) {
    String query = _searchController.text.toLowerCase();
    setState(() {
      filteredTopics = topics
          .where((topic) => topic["title"].toLowerCase().contains(query))
          .toList();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: AppBar(
        backgroundColor: AppColors.backgroundColor,
        title: CustomSearchBar(
            controller: _searchController, onChanged: _filterTopics),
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
                  onTap: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => SearchByAuthorPage()));
                  },
                  child: Text("Author",
                      style: TextStyle(fontSize: 16, color: AppColors.textColor)),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: filteredTopics.length,
              itemBuilder: (context, index) {
                String title = filteredTopics[index]["title"];
                return ListTile(
                  leading: Image.asset(filteredTopics[index]["image"],
                      width: 70, height: 70, fit: BoxFit.cover),
                  title: Text(title,
                      style: TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text(filteredTopics[index]["description"]),
                  trailing: ElevatedButton(
                    onPressed: () => toggleSave(title),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: savedStates[title] == true
                          ? AppColors.primaryColor
                          : AppColors.backgroundColor,
                      foregroundColor: savedStates[title] == true
                          ? AppColors.backgroundColor
                          : AppColors.primaryColor,
                      side: BorderSide(color: AppColors.primaryColor),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(6)),
                    ),
                    child: Text(savedStates[title] == true ? "Saved" : "Save"),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
