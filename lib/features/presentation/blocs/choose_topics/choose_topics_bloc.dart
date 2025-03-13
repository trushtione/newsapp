import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/features/presentation/blocs/choose_topics/choose_topics_event.dart';
import 'package:news_app/features/presentation/blocs/choose_topics/choose_topics_state.dart';

class ChooseTopicsBloc extends Bloc<ChooseTopicsEvent, ChooseTopicsState> {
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
    on<SelectTopic>((event, emit) {
  final updatedSelectedTopics = Set<String>.from(state.selectedTopics);

  if (updatedSelectedTopics.contains(event.topic)) {
    updatedSelectedTopics.remove(event.topic);
  } else {
    updatedSelectedTopics.add(event.topic);
  }

  emit(state.copyWith(selectedTopics: updatedSelectedTopics));
});

    on<SearchTopics>((event, emit) {
      final filtered = state.topics
          .where((topic) =>
              topic.toLowerCase().contains(event.query.toLowerCase()))
          .toList();
      emit(state.copyWith(filteredTopics: filtered));
    });
  }
}
