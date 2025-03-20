import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/features/data/repository/author_repository.dart';
import 'package:news_app/features/presentation/blocs/author/author_event.dart';
import 'package:news_app/features/presentation/blocs/author/author_state.dart';

class AuthorProfileBloc extends Bloc<AuthorProfileEvent, AuthorProfileState> {
  final AuthorProfileRepository repository;

  AuthorProfileBloc(this.repository) : super(AuthorProfileInitial()) {
    on<FetchAuthorNews>(_onFetchAuthorNews);
    on<FetchRecentNews>(_onFetchRecentNews);
  }

  void _onFetchAuthorNews(FetchAuthorNews event, Emitter<AuthorProfileState> emit) async {
    emit(AuthorProfileLoading());
    try {
      final articles = await repository.fetchAuthorNews();
      emit(AuthorProfileLoaded(articles));
    } catch (e) {
      emit(AuthorProfileError(e.toString()));
    }
  }

  void _onFetchRecentNews(FetchRecentNews event, Emitter<AuthorProfileState> emit) async {
    emit(AuthorProfileLoading());
    try {
      final articles = await repository.fetchRecentNews();
      emit(AuthorProfileLoaded(articles));
    } catch (e) {
      emit(AuthorProfileError(e.toString()));
    }
  }
}
