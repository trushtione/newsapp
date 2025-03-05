import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:news_app/features/data/model/news_article_model.dart';
import 'package:news_app/features/domain/repository/news_repository.dart';
import 'news_event.dart';
import 'news_state.dart';

class NewsBloc extends Bloc<NewsEvent, NewsState> {
  final NewsRepository newsRepository;

  NewsBloc({required this.newsRepository}) : super(NewsInitial());

  @override
  Stream<NewsState> mapEventToState(NewsEvent event) async* {
    if (event is FetchTrendingNews) {
      yield NewsLoading();
      try {
        final trendingNews = await newsRepository.fetchTrendingNews();
        final latestNews = await newsRepository.fetchLatestNews();
        yield NewsLoaded(trendingNews: trendingNews, latestNews: latestNews);
      } catch (e) {
        yield NewsError(message: e.toString());
      }
    } else if (event is FetchLatestNews) {
      yield NewsLoading();
      try {
        final trendingNews = await newsRepository.fetchTrendingNews();
        final latestNews = await newsRepository.fetchLatestNews();
        yield NewsLoaded(trendingNews: trendingNews, latestNews: latestNews);
      } catch (e) {
        yield NewsError(message: e.toString());
      }
    }
  }
}