import 'package:news_app/export.dart';
import 'package:news_app/features/presentation/blocs/choose_topics/choose_topics_event.dart';
import 'package:news_app/features/presentation/blocs/choose_topics/choose_topics_state.dart';

class ChooseTopicsBloc extends Bloc<ChooseTopicsEvent, ChooseTopicsState> {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  ChooseTopicsBloc()
      : super(
          ChooseTopicsState(
            topics: [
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
            ],
            filteredTopics: [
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
            ],
            selectedTopics: <String>{},
          ),
        ) {
    on<SelectTopic>((event, emit) async {
      final updatedSelectedTopics = Set<String>.from(state.selectedTopics);

      if (updatedSelectedTopics.contains(event.topic)) {
        updatedSelectedTopics.remove(event.topic);
      } else {
        updatedSelectedTopics.add(event.topic);
      }

      emit(state.copyWith(selectedTopics: updatedSelectedTopics));
      final prefs = await SharedPreferences.getInstance();
      await prefs.setStringList(
          'selected_topics', updatedSelectedTopics.toList());
          await _saveSelectedTopicsToFirestore(updatedSelectedTopics);
    });

    on<SearchTopics>((event, emit) {
      final filtered = state.topics
          .where((topic) =>
              topic.toLowerCase().contains(event.query.toLowerCase()))
          .toList();
      emit(state.copyWith(filteredTopics: filtered));
    });
  
  on<LoadSavedTopics>((event, emit) async {
  final selectedTopics = await _fetchSelectedTopicsFromFirestore();
  emit(state.copyWith(selectedTopics: selectedTopics));
});
}
    Future<void> _saveSelectedTopicsToFirestore(Set<String> selectedTopics) async {
      final user = FirebaseAuth.instance.currentUser;
      if (user != null) {
        await _firestore
          .collection('topics')
          .doc(user.uid)
          .set({'selectedTopics': selectedTopics.toList()}, SetOptions(merge: true));
      }
    }
  
    Future<Set<String>> _fetchSelectedTopicsFromFirestore() async {
      final user = FirebaseAuth.instance.currentUser;
      if (user != null) {
        final doc = await _firestore.collection('topics').doc(user.uid).get();
        if (doc.exists && doc.data() != null) {
          List<String> topics = List<String>.from(doc.data()!['selectedTopics'] ?? []);
          return Set<String>.from(topics);
        }
      }
      return {};
    }
  }


