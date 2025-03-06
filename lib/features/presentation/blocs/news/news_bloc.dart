import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:news_app/features/data/model/news_article_model.dart';
import 'package:news_app/features/domain/repository/news_repository.dart';
import 'news_event.dart';
import 'news_state.dart';

class NewsBloc extends Bloc<NewsEvent, NewsState> {
  final NewsRepository newsRepository;

  NewsBloc({required this.newsRepository}) : super(NewsInitial()) {
    on<FetchTrendingNews>(_onFetchTrendingNews);
    on<FetchLatestNews>(_onFetchLatestNews);
  }

  void _onFetchTrendingNews(FetchTrendingNews event, Emitter<NewsState> emit) async {
    emit(NewsLoading());
    try {
      final trendingNews = await newsRepository.fetchTrendingNews();
      final latestNews = await newsRepository.fetchLatestNews();
      emit(NewsLoaded(trendingNews: trendingNews, latestNews: latestNews));
    } catch (e) {
      emit(NewsError(message: e.toString()));
    }
  }

  void _onFetchLatestNews(FetchLatestNews event, Emitter<NewsState> emit) async {
    emit(NewsLoading());
    try {
      final trendingNews = await newsRepository.fetchTrendingNews();
      final latestNews = await newsRepository.fetchLatestNews();
      emit(NewsLoaded(trendingNews: trendingNews, latestNews: latestNews));
    } catch (e) {
      emit(NewsError(message: e.toString()));
    }
  }
}