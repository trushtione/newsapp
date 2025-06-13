import 'package:bloc/bloc.dart';
import 'package:news_app/features/data/model/news_article_model.dart';
import 'package:news_app/features/domain/repository/explore_repository.dart';
import 'package:news_app/features/presentation/blocs/explore/explore_event.dart';
import 'package:news_app/features/presentation/blocs/explore/explore_state.dart';

class ExploreBloc extends Bloc<ExploreEvent, ExploreState> {
  final ExploreRepository exploreRepository;

  ExploreBloc(this.exploreRepository) : super(ExploreInitial()) {
    on<FetchExploreNews>(_onFetchExploreNews);
    on<ReportArticle>((event, emit) {
      if (state is ExploreLoaded) {
        final currentState = state as ExploreLoaded;
        final updatedList = List<NewsArticle>.from(currentState.popularTopicNews)
          ..removeWhere((a) => a.url == event.article.url);
        emit(currentState.copyWith(popularTopicNews: updatedList));
      }
    });
  }

  Future<void> _onFetchExploreNews(
      FetchExploreNews event, Emitter<ExploreState> emit) async {
    emit(ExploreLoading()); 

    try {
      print("Fetching news articles..."); 

      List<Map<String, dynamic>> topics = [];
      List<NewsArticle> popularTopics = [];

      try {
        topics = exploreRepository.getTopics();
        print("Fetched ${topics.length} static topics");
      } catch (e) {
        print("Error fetching static topics: $e");
      }

      try {
        popularTopics = await exploreRepository.fetchPopularTopic();
        print("Fetched ${popularTopics.length} popular articles");
      } catch (e) {
        print("Error fetching popular topics: $e");
      }

      if (topics.isEmpty && popularTopics.isEmpty) {
        emit(ExploreError("No news found."));
      } else {
        emit(ExploreLoaded(topicList: topics, popularTopicNews: popularTopics));
      }
    } catch (e) {
      print("Error fetching news: $e");
      emit(ExploreError("Failed to load news: ${e.toString()}"));
    }
  }
}
