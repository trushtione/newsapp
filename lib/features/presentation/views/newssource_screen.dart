import 'package:news_app/export.dart';

class news_source_screen extends StatefulWidget {
  @override
  _NewsSourceScreenState createState() => _NewsSourceScreenState();
}

class _NewsSourceScreenState extends State<news_source_screen> {
  final TextEditingController _searchController = TextEditingController();
  final List<Map<String, dynamic>> _newsSources = [
    {'name': 'CNBC', 'icon': 'assets/cnbc.png', 'isFollowing': false},
    {'name': 'VICE', 'icon': 'assets/vice.png', 'isFollowing': false},
    {'name': 'Vox', 'icon': 'assets/vox.png', 'isFollowing': false},
    {'name': 'BBC News', 'icon': 'assets/bbc.png', 'isFollowing': false},
    {'name': 'SCMP', 'icon': 'assets/scmp.png', 'isFollowing': false},
    {'name': 'CNN', 'icon': 'assets/cnn.png', 'isFollowing': false},
    {'name': 'MSN', 'icon': 'assets/msn.png', 'isFollowing': false},
    {'name': 'CNET', 'icon': 'assets/cnet.png', 'isFollowing': false},
    {'name': 'USA Today', 'icon': 'assets/usa_today.png', 'isFollowing': false},
    {'name': 'TIME', 'icon': 'assets/time.png', 'isFollowing': false},
    {'name': 'Buzzfeed', 'icon': 'assets/buzzfeed.png', 'isFollowing': false},
    {'name': 'Daily Mail', 'icon': 'assets/daily_mail.png', 'isFollowing': false},
  ];

  List<Map<String, dynamic>> _filteredNewsSources = [];

  @override
  void initState() {
    super.initState();
    _filteredNewsSources = _newsSources;

    _searchController.addListener(() {
      filterNewsSources();
    });
  }

  void filterNewsSources() {
    setState(() {
      _filteredNewsSources = _newsSources
          .where((source) => source['name']
              .toLowerCase()
              .contains(_searchController.text.toLowerCase()))
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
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
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 1,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(8.0),
              ),
              child: TextField(
                controller: _searchController,
                decoration: InputDecoration(
                  hintText: 'Search',
                  suffixIcon: Icon(Icons.search, color: Colors.grey[600]),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8.0),
                    borderSide: BorderSide.none,
                  ),
                  
                  filled: true,
                  fillColor: Colors.grey[200],
                ),
              ),
            ),
          ),
          Expanded(
            child: GridView.builder(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 8.0,
                mainAxisSpacing: 8.0,
                childAspectRatio: 0.8,
              ),
              itemCount: _filteredNewsSources.length,
              itemBuilder: (context, index) {
                final source = _filteredNewsSources[index];
                return Column(
                  children: [
                    Expanded(
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8.0),
                          color: Colors.grey[200],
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
                        setState(() {
                          source['isFollowing'] = !source['isFollowing'];
                        });
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: source['isFollowing'] ? Color(0xFF1877F2) : Colors.grey[300],
                        foregroundColor: source['isFollowing'] ? Colors.white : Color(0xFF1877F2),
                        minimumSize: Size(80, 30),
                        shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(6), 
                        side: BorderSide(
                        color: source['isFollowing'] ? Color(0xFF1877F2): Color(0xFF1877F2), 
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
            ),
          ),
          SizedBox(height: 20),
          // Spacer(),
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: CustomButton(text: "Next", onPressed: (){
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => fillprofile_screen(),
                ),
              );
            }),
          )
          // Padding(
          //   padding: const EdgeInsets.all(16.0),
          //   child: SizedBox(
          //     width: double.infinity,
          //     child: ElevatedButton(
          //       onPressed: () {
          //         print("Next button pressed");
          //       },
          //       style: ElevatedButton.styleFrom(
          //         padding: const EdgeInsets.symmetric(vertical: 16),
          //         backgroundColor: Color(0xFF1877F2),
          //         shape: RoundedRectangleBorder(
          //           borderRadius: BorderRadius.circular(8),
          //         ),
          //       ),
          //       child: GestureDetector(
          //         onTap: () {
          //           Navigator.push(
          //             context,
          //             MaterialPageRoute(builder: (context) => fillprofile_screen()),
          //           );
          //         },
          //         child: const Text(
          //           'Next',
          //           style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
          //         ),
          //       ),
          //     ),
          //   ),
          // ),
        ],
      ),
    );
  }
}
