import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/export.dart';
import 'package:news_app/features/domain/entities/colors.dart';
import 'package:news_app/features/presentation/Widgets/app_page_padding.dart';
import 'package:news_app/features/presentation/blocs/choose_topics/choose_topics_bloc.dart';
import 'package:news_app/features/presentation/blocs/choose_topics/choose_topics_event.dart';
import 'package:news_app/features/presentation/blocs/choose_topics/choose_topics_state.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:shared_preferences/shared_preferences.dart';

class TopicsPage extends StatefulWidget {
  final List<Map<String, dynamic>> topics;
  const TopicsPage({Key? key, required this.topics}) : super(key: key);

  @override
  _TopicsPageState createState() => _TopicsPageState();
}

class _TopicsPageState extends State<TopicsPage> {
  late List<Map<String, dynamic>> _topics;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_topics.isEmpty) {
      _topics = List<Map<String, dynamic>>.from(widget.topics);

      WidgetsBinding.instance.addPostFrameCallback((_) {
        final bloc = context.read<ChooseTopicsBloc>();
        bloc.add(LoadSavedTopics());

        _syncWithFirestore(bloc);
      });
    }
  }

  @override
  void initState() {
    super.initState();
    _topics = [];
  }

  Future<void> _syncWithFirestore(ChooseTopicsBloc bloc) async {
    try {
      final user = FirebaseAuth.instance.currentUser;
      if (user != null) {
        final doc = await FirebaseFirestore.instance
            .collection('topics')
            .doc(user.uid)
            .get();

        if (doc.exists && doc.data() != null) {
          final List<dynamic> topics = doc.data()!['selectedTopics'] ?? [];
          final Set<String> savedTopics =
              Set<String>.from(topics.cast<String>());

          if (savedTopics.isNotEmpty) {
            setState(() {
              for (var topic in _topics) {
                final topicTitle = topic['title'] as String;
                topic['isSaved'] = savedTopics.contains(topicTitle);
              }
            });

            final prefs = await SharedPreferences.getInstance();
            await prefs.setStringList('selected_topics', savedTopics.toList());
          }
        }
      }
    } catch (e) {
      print('Error syncing with Firestore: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ChooseTopicsBloc, ChooseTopicsState>(
      listener: (context, state) {
        setState(() {
          for (var topic in _topics) {
            final topicTitle = topic['title'] as String;
            topic['isSaved'] = state.selectedTopics.contains(topicTitle);
          }
        });
      },
      builder: (context, state) {
        return Scaffold(
          backgroundColor: AppColors.backgroundColor,
          appBar: AppBar(
            backgroundColor: AppColors.backgroundColor,
            elevation: 0,
            scrolledUnderElevation: 0,
            leading: IconButton(
              icon: Icon(Icons.arrow_back, color: AppColors.textColor),
              onPressed: () => Navigator.of(context).pop(),
            ),
            title: const Text('All Topics',
                style: TextStyle(color: AppColors.textColor)),
          ),
          body: AppPagePadding(
            child: ListView.builder(
              itemCount: _topics.length,
              itemBuilder: (context, index) {
                final topic = _topics[index];
                final topicTitle = topic['title'] as String;
                final isSaved = topic['isSaved'] == true;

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
                    topicTitle,
                    style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: AppColors.textColor),
                  ),
                  subtitle: Text(
                    topic['description'] ?? '',
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style:
                        TextStyle(color: AppColors.textColor.withOpacity(0.7)),
                  ),
                  trailing: OutlinedButton(
                    onPressed: () {
                      final bloc = context.read<ChooseTopicsBloc>();
                      bloc.add(SelectTopic(topicTitle));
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
                        color: isSaved
                            ? AppColors.backgroundColor
                            : AppColors.primaryColor,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        );
      },
    );
  }
}
