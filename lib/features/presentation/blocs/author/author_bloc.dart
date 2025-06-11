import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/features/data/repository/author_repository.dart';
import 'package:news_app/features/presentation/blocs/author/author_event.dart';
import 'package:news_app/features/presentation/blocs/author/author_state.dart';

class AuthorProfileBloc extends Bloc<AuthorProfileEvent, AuthorProfileState> {
  final AuthorProfileRepository repository;
  List<dynamic> authorNews = [];
  List<dynamic> recentNews = [];
  Map<String, dynamic> authorData = {};

  AuthorProfileBloc(this.repository) : super(AuthorProfileInitial()) {
    on<FetchAuthorNews>(_onFetchAuthorNews);
    on<FetchRecentNews>(_onFetchRecentNews);
    on<FetchAuthorAndRecentNews>(_onFetchAuthorAndRecentNews);
    on<RemoveNews>(_onRemoveNews);
    on<UndoRemoveNews>(_onUndoRemoveNews);
  }

  void _onFetchAuthorNews(
      FetchAuthorNews event, Emitter<AuthorProfileState> emit) async {
    emit(AuthorProfileLoading());
    try {
      authorNews = await repository.fetchAuthorNews();
      emit(AuthorProfileLoaded(authorNews, recentNews, authorData));
    } catch (e) {
      emit(AuthorProfileError(e.toString()));
    }
  }

  void _onFetchRecentNews(
      FetchRecentNews event, Emitter<AuthorProfileState> emit) async {
    emit(AuthorProfileLoading());
    try {
      recentNews = await repository.fetchRecentNews();
      emit(AuthorProfileLoaded(authorNews, recentNews, {
        'website': 'https://www.bbc.com/news',
      }));
    } catch (e) {
      emit(AuthorProfileError(e.toString()));
    }
  }

  void _onFetchAuthorAndRecentNews(
      FetchAuthorAndRecentNews event, Emitter<AuthorProfileState> emit) async {
    if (!event.forceRefresh) {
      emit(AuthorProfileLoading());
    }

    try {
      final fetchedAuthorNews = await repository.fetchAuthorNews();
      final fetchedRecentNews = await repository.fetchRecentNews();
      final fetchedAuthorData = await repository.fetchAuthorData();

      emit(AuthorProfileLoaded(
          fetchedAuthorNews, fetchedRecentNews, fetchedAuthorData));
    } catch (e) {
      emit(AuthorProfileError(e.toString()));
    }
  }

  void _onRemoveNews(RemoveNews event, Emitter<AuthorProfileState> emit) {
    if (state is AuthorProfileLoaded) {
      final currentState = state as AuthorProfileLoaded;
      final updatedNews =
          List<Map<String, dynamic>>.from(currentState.authorNews)
              .where((article) => article['id']?.toString() != event.newsId)
              .toList();

      emit(AuthorProfileLoaded(
        updatedNews,
        currentState.recentNews,
        currentState.authorData,
      ));
    }
  }

  void _onUndoRemoveNews(
      UndoRemoveNews event, Emitter<AuthorProfileState> emit) {
    if (state is AuthorProfileLoaded) {
      final currentState = state as AuthorProfileLoaded;
      final updatedNews =
          List<Map<String, dynamic>>.from(currentState.authorNews)
            ..add(event.article);

      emit(AuthorProfileLoaded(
        updatedNews,
        currentState.recentNews,
        currentState.authorData,
      ));
    }
  }
}
