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
class LoadSavedTopics extends ChooseTopicsEvent {
  @override
  List<Object> get props => [];
}


class SearchTopics extends ChooseTopicsEvent {
  final String query;

  SearchTopics(this.query);

  @override
  List<Object> get props => [query];
}
