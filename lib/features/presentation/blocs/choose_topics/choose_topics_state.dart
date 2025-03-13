import 'package:news_app/export.dart';

class ChooseTopicsState extends Equatable {
  final List<String> topics;
  final List<String> filteredTopics;
  final Set<String> selectedTopics; 

  ChooseTopicsState({
    required this.topics,
    required this.filteredTopics,
    required this.selectedTopics,
  });

  ChooseTopicsState copyWith({
    List<String>? topics,
    List<String>? filteredTopics,
    Set<String>? selectedTopics,
  }) {
    return ChooseTopicsState(
      topics: topics ?? this.topics,
      filteredTopics: filteredTopics ?? this.filteredTopics,
      selectedTopics: selectedTopics ?? this.selectedTopics ?? {},
    );
  }

  @override
  List<Object?> get props => [topics, filteredTopics, selectedTopics];
}
