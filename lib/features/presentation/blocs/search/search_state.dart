abstract class SearchState {}

class SearchLoading extends SearchState {
  final bool isLoading;
  SearchLoading({this.isLoading = true});
}

class SearchAuthorsLoaded extends SearchState {
  final List<Map<String, dynamic>> authors;
  SearchAuthorsLoaded(this.authors);
}

class SearchNewsLoaded extends SearchState {
  final List<dynamic> articles;
  SearchNewsLoaded(this.articles);
}


class SearchTopicsLoaded extends SearchState {
  final List<Map<String, dynamic>> allTopics;
  final List<Map<String, dynamic>> filteredTopics;
  final Map<String, bool> savedStates;

  SearchTopicsLoaded(this.allTopics, {this.savedStates = const {}, this.filteredTopics = const []});
      // : filteredTopics = filtered ?? allTopics;

  @override
  List<Object> get props => [allTopics, filteredTopics, savedStates];
}

class SearchError extends SearchState {
  final String message;
  SearchError(this.message);
}
