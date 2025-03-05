import 'package:news_app/export.dart';

class ChooseTopicsScreen extends StatefulWidget {
  @override
  _ChooseTopicsScreenState createState() => _ChooseTopicsScreenState();
}

class _ChooseTopicsScreenState extends State<ChooseTopicsScreen> {
  final List<String> topics = [
    "National",
    "International",
    "Sport",
    "Lifestyle",
    "Business",
    "Health",
    "Fashion",
    "Technology",
    "Science",
    "Art",
    "Politics"
  ];

  String? selectedTopic;
  String searchQuery = "";
  List<String> filteredTopics = [];
  TextEditingController searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    filteredTopics = List.from(topics);
  }

  void selectTopic(String topic) {
    setState(() {
      if (selectedTopic == topic) {
        selectedTopic = null;
      } else {
        selectedTopic = topic;
      }
    });
  }

  void updateSearchQuery(String query) {
    final filtered = topics.where((topic) {
      return topic.toLowerCase().contains(query.toLowerCase());
    }).toList();

    setState(() {
      filteredTopics = filtered;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: AppBar(
        backgroundColor: AppColors.backgroundColor,
        title: Text('Choose your Topics'),
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: Column(
        children: [
          CustomSearchBar(
            controller: searchController,
            onChanged: updateSearchQuery,
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: SingleChildScrollView(
                child: Wrap(
                  spacing: 8.0,
                  runSpacing: 8.0,
                  children: filteredTopics.map((topic) {
                    final isSelected = selectedTopic == topic;
                    return GestureDetector(
                      onTap: () => selectTopic(topic),
                      child: Container(
                        padding: EdgeInsets.symmetric(
                            vertical: 12.0, horizontal: 16.0),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? AppColors.primaryColor
                              : AppColors.backgroundColor,
                          borderRadius: BorderRadius.circular(8.0),
                          border: Border.all(
                            color: AppColors.primaryColor,
                          ),
                        ),
                        child: Text(
                          topic,
                          style: TextStyle(
                            color: isSelected ? AppColors.backgroundColor : AppColors.primaryColor,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),
          ),
          SizedBox(
            height: 20,
          ),
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: CustomButton(
                text: "Next",
                onPressed: () {
                  print('Selected topic: $selectedTopic');
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => NewsSourceScreen(),
                    ),
                  );
                }),
          )
        ],
      ),
    );
  }
}
