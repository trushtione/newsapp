import 'package:bloc/bloc.dart';
import 'package:news_app/features/data/model/news_article_model.dart';
import 'package:news_app/features/domain/repository/news_repository.dart';
import 'news_event.dart';
import 'news_state.dart';

class NewsBloc extends Bloc<NewsEvent, NewsState> {
  final NewsRepository newsRepository;

  NewsBloc({required this.newsRepository}) : super(NewsInitial()) {
    on<FetchTrendingNews>(_onFetchTrendingNews);
    on<FetchLatestNews>(_onFetchLatestNews);
    on<ChangeCategory>(_onChangeCategory);
    on<SearchNews>(_onSearchNews);
    on<RemoveNewsArticle>((event, emit) {
      if (state is NewsLoaded) {
        final currentState = state as NewsLoaded;
        List<NewsArticle> updatedTrending = currentState.trendingNews;
        List<NewsArticle> updatedLatest = currentState.latestNews;

        if (event.listType == NewsListType.trending || event.listType == NewsListType.both) {
          updatedTrending = List<NewsArticle>.from(currentState.trendingNews)
            ..removeWhere((a) => a.url == event.article.url);
        }
        if (event.listType == NewsListType.latest || event.listType == NewsListType.both) {
          updatedLatest = List<NewsArticle>.from(currentState.latestNews)
            ..removeWhere((a) => a.url == event.article.url);
        }
        emit(currentState.copyWith(
          trendingNews: updatedTrending,
          latestNews: updatedLatest,
        ));
      }
    });
  }

  void _onFetchTrendingNews(
      FetchTrendingNews event, Emitter<NewsState> emit) async {
    emit(NewsLoading());
    try {
      final trendingNews = await newsRepository.fetchTrendingNews();
      final latestNews = await newsRepository.fetchLatestNews();
      emit(NewsLoaded(trendingNews: trendingNews, latestNews: latestNews));
    } catch (e) {
      emit(NewsError(message: e.toString()));
    }
  }

  void _onFetchLatestNews(
      FetchLatestNews event, Emitter<NewsState> emit) async {
    emit(NewsLoading());
    try {
      final trendingNews = await newsRepository.fetchTrendingNews();
      final latestNews =
          await newsRepository.fetchLatestNews(category: event.category);
      emit(NewsLoaded(
          trendingNews: trendingNews,
          latestNews: latestNews,
          selectedCategory: event.category ?? 'All'));
    } catch (e) {
      emit(NewsError(message: e.toString()));
    }
  }

  void _onChangeCategory(ChangeCategory event, Emitter<NewsState> emit) async {
    try {
      final trendingNews = await newsRepository.fetchTrendingNews();
      final latestNews =
          await newsRepository.fetchLatestNews(category: event.category);
      emit(NewsLoaded(
        trendingNews: trendingNews,
        latestNews: latestNews,
        selectedCategory: event.category,
      ));
    } catch (e) {
      emit(NewsError(message: e.toString()));
    }
  }

  void _onSearchNews(SearchNews event, Emitter<NewsState> emit) {
    if (state is NewsLoaded) {
      final currentState = state as NewsLoaded;
      emit(currentState.copyWith(
        searchQuery: event.query,
      ));
    }
  }
}
