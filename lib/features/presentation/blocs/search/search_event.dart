abstract class SearchEvent {}

class FetchAuthors extends SearchEvent {}

class SearchAuthors extends SearchEvent {
  final String query;
  SearchAuthors(this.query);
}

class ToggleFollowEvent extends SearchEvent {
  final String authorName;
  ToggleFollowEvent(this.authorName);
}

class FetchNews extends SearchEvent {}

class SearchNewsQuery extends SearchEvent {
  final String query;
  SearchNewsQuery(this.query);
}

class LoadTopics extends SearchEvent {}

class SearchTopics extends SearchEvent {
  final String query;
  SearchTopics(this.query);
}

class ToggleSaveTopic extends SearchEvent {
  final String topicTitle;
  ToggleSaveTopic(this.topicTitle);
}
