import 'package:flutter/material.dart';
import 'package:news_app/newssource.dart';

class ChooseTopicsPage extends StatefulWidget {
  @override
  _ChooseTopicsPageState createState() => _ChooseTopicsPageState();
}

class _ChooseTopicsPageState extends State<ChooseTopicsPage> {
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

  @override
  void initState() {
    super.initState();
    filteredTopics = List.from(topics); // Initialize with all topics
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
    setState(() {
      searchQuery = query;
      filteredTopics = topics
          .where((topic) => topic.toLowerCase().contains(query.toLowerCase()))
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Choose your Topics'),
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              decoration: InputDecoration(
                prefixIcon: Icon(Icons.search),
                hintText: 'Search',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              onChanged: updateSearchQuery, // Call this method on text change
            ),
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
                          color: isSelected ? Colors.blue : Colors.transparent,
                          borderRadius: BorderRadius.circular(8.0),
                          border: Border.all(
                            color: Colors.blue,
                          ),
                        ),
                        child: Text(
                          topic,
                          style: TextStyle(
                            color: isSelected ? Colors.white : Colors.blue,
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
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: selectedTopic != null
                    ? () {
                        print('Selected topic: $selectedTopic');
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => NewsSourcePage(),
                          ),
                        );
                      }
                    : null,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  backgroundColor: selectedTopic != null
                      ? Colors.blue
                      : Colors.grey,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: Text(
                  'Next',
                  style: TextStyle(fontSize: 16, color: Colors.white),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
