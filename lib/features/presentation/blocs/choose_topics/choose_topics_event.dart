import 'package:equatable/equatable.dart';

abstract class ChooseTopicsEvent extends Equatable {
  @override
  List<Object> get props => [];
}

class SelectTopic extends ChooseTopicsEvent {
  final String topic;

  SelectTopic(this.topic);

  @override
  List<Object> get props => [topic];
}
// class ToggleTopic extends ChooseTopicsEvent {
//   final String topic;
  
//   // final updatedTopics = Set<String>.from(state.selectedTopics);

//   ToggleTopic(this.topic);
//   @override
//   List<Object> get props => [topic];
// }

class SearchTopics extends ChooseTopicsEvent {
  final String query;

  SearchTopics(this.query);

  @override
  List<Object> get props => [query];
}
