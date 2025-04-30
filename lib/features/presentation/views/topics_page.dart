import 'package:flutter/material.dart';
import 'package:news_app/features/domain/entities/colors.dart';
import 'package:news_app/features/presentation/Widgets/app_page_padding.dart';

class TopicsPage extends StatelessWidget {
  final List<Map<String, dynamic>> topics;
  const TopicsPage({Key? key, required this.topics}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: AppBar(
        backgroundColor: AppColors.backgroundColor,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: AppColors.textColor),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text('All Topics'),
      ),
      body: AppPagePadding(
        child: ListView.builder(
          itemCount: topics.length,
          itemBuilder: (context, index) {
            final topic = topics[index];
            return StatefulBuilder(
              builder: (context, setStateBtn) {
                bool isSaved = topic['isSaved'] ?? false;
                return ListTile(
                  contentPadding: EdgeInsets.symmetric(horizontal: 0),
                  leading: topic['image'] != null
                      ? Image.asset(
                          topic['image'],
                          width: 60,
                          height: 60,
                          fit: BoxFit.cover,
                        )
                      : null,
                  title: Text(
                    topic['title'] ?? '',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(
                    topic['description'] ?? '',
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  trailing: OutlinedButton(
                    onPressed: () {
                      setStateBtn(() {
                        topic['isSaved'] = !isSaved;
                      });
                    },
                    style: OutlinedButton.styleFrom(
                      backgroundColor: isSaved
                          ? AppColors.primaryColor
                          : AppColors.backgroundColor,
                      side: BorderSide(color: AppColors.primaryColor),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(6),
                      ),
                      minimumSize: Size(70, 36),
                      padding: EdgeInsets.zero,
                    ),
                    child: Text(
                      isSaved ? 'Saved' : 'Save',
                      style: TextStyle(
                        color: isSaved ? AppColors.backgroundColor : AppColors.primaryColor,
                      ),
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
} 