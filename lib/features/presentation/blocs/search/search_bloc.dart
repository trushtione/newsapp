import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/features/data/repository/search_repo.dart';
import 'package:news_app/features/presentation/blocs/search/search_event.dart';
import 'package:news_app/features/presentation/blocs/search/search_state.dart';
import 'package:shared_preferences/shared_preferences.dart';


class SearchBloc extends Bloc<SearchEvent, SearchState> {
  final SearchRepository searchRepository;

  List<dynamic> allArticles = [];
  List<Map<String, dynamic>> allAuthors = [];
  List<Map<String, dynamic>> allTopics = [];
   List<Map<String, dynamic>> filteredTopics = [];
  Map<String, bool> savedStates = {};

  SearchBloc(this.searchRepository) : super(SearchLoading()) {
    
    on<FetchAuthors>((event, emit) async {
      emit(SearchLoading());
      try {
        allAuthors = await searchRepository.fetchAuthors();
        emit(SearchAuthorsLoaded(allAuthors));
      } catch (e) {
        emit(SearchError(e.toString()));
      }
    });

    on<SearchAuthors>((event, emit) {
      if (allAuthors.isEmpty) {
        emit(SearchError("No authors found"));
        return;
      }
      final filteredAuthors = allAuthors
          .where((author) =>
              author['name'].toLowerCase().contains(event.query.toLowerCase()))
          .toList();
      emit(SearchAuthorsLoaded(filteredAuthors));
    });

    on<ToggleFollowEvent>((event, emit) {
      allAuthors = allAuthors.map((author) {
        if (author['name'] == event.authorName) {
          return {...author, 'following': !author['following']};
        }
        return author;
      }).toList();
      emit(SearchAuthorsLoaded(allAuthors));
    });

    on<FetchNews>((event, emit) async {
      emit(SearchLoading());
      try {
        allArticles = await searchRepository.fetchNews();
        emit(SearchNewsLoaded(allArticles));
      } catch (e) {
        emit(SearchError(e.toString()));
      }
    });

    on<SearchNewsQuery>((event, emit) {
      if (allArticles.isEmpty) {
        emit(SearchError("No articles found"));
        return;
      }
      final filteredArticles = allArticles
          .where((article) =>
              (article['title'] ?? '').toLowerCase().contains(event.query.toLowerCase()))
          .toList();
      emit(SearchNewsLoaded(filteredArticles));
    });

    on<LoadTopics>((event, emit) async {
      emit(SearchLoading());
      try {
        allTopics = await searchRepository.getTopics(); 
        final prefs = await SharedPreferences.getInstance();

        savedStates = {};
        for (var topic in allTopics) {
          savedStates[topic["title"]] = prefs.getBool(topic["title"]) ?? false;
        }

        emit(SearchTopicsLoaded(allTopics, savedStates: savedStates, filteredTopics: allTopics,));

      } catch (e) {
        emit(SearchError(e.toString()));
      }
    });

    on<SearchTopics>((event, emit) {
      if (allTopics.isEmpty) {
        emit(SearchError("No topics found"));
        return;
      }
      final filteredTopics = allTopics
          .where((topic) =>
              topic["title"].toLowerCase().contains(event.query.toLowerCase()))
          .toList();
       emit(SearchTopicsLoaded(allTopics, savedStates: savedStates, filteredTopics: filteredTopics));

    });

    on<ToggleSaveTopic>((event, emit) async {
  final prefs = await SharedPreferences.getInstance();

  savedStates[event.topicTitle] = !(savedStates[event.topicTitle] ?? false);
  prefs.setBool(event.topicTitle, savedStates[event.topicTitle]!);

  emit(SearchTopicsLoaded(
    allTopics, 
    savedStates: savedStates, 
    filteredTopics: filteredTopics.isNotEmpty ? filteredTopics : allTopics,
  ));
});

  }
}
