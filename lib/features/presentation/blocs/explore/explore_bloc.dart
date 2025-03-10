import 'package:bloc/bloc.dart';
import 'package:news_app/features/data/model/news_article_model.dart';
import 'package:news_app/features/domain/repository/explore_repository.dart';
import 'package:news_app/features/presentation/blocs/explore/explore_event.dart';
import 'package:news_app/features/presentation/blocs/explore/explore_state.dart';

class ExploreBloc extends Bloc<ExploreEvent, ExploreState> {
  final ExploreRepository exploreRepository;

  ExploreBloc(this.exploreRepository) : super(ExploreInitial()) {
    on<FetchExploreNews>(_onFetchExploreNews);
  }

  Future<void> _onFetchExploreNews(
      FetchExploreNews event, Emitter<ExploreState> emit) async {
    emit(ExploreLoading()); 

    try {
      print("Fetching news articles..."); 

      List<NewsArticle> topics = [];
      List<NewsArticle> popularTopics = [];

      try {
        topics = await exploreRepository.fetchTopic();
        print("Fetched ${topics.length} topic articles");
      } catch (e) {
        print("Error fetching topics: $e");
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
        emit(ExploreLoaded(topicNews: topics, popularTopicNews: popularTopics));
      }
    } catch (e) {
      print("Error fetching news: $e");
      emit(ExploreError("Failed to load news: ${e.toString()}"));
    }
  }
}
