import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:news_app/features/data/model/news_article_model.dart';
import 'package:news_app/features/domain/repository/bookmark_repository.dart';

import 'package:news_app/features/presentation/blocs/bookmark_list/bookmark_list_event.dart';
import 'package:news_app/features/presentation/blocs/bookmark_list/bookmark_list_state.dart';


class BookmarkBloc extends Bloc<BookmarkEvent, BookmarkState> {
  final BookmarkRepository _bookmarkRepository;
  List<NewsArticle> _bookmarkedArticles = [];

  BookmarkBloc({required BookmarkRepository repository}) 
      : _bookmarkRepository = repository, 
        super(BookmarkInitial()) {
    on<FetchBookmarkedNews>(_onFetchBookmarkedNews);
    on<SearchBookmarkedNews>(_onSearchBookmarkedNews);
    on<AddBookmark>(_onAddBookmark);
    on<RemoveBookmark>(_onRemoveBookmark);
  }

  Future<void> _onFetchBookmarkedNews(
      FetchBookmarkedNews event, Emitter<BookmarkState> emit) async {
    emit(BookmarkLoading());
    try {
      _bookmarkedArticles = await _bookmarkRepository.fetchBookmarks();
      emit(BookmarkLoaded(List.from(_bookmarkedArticles)));
    } catch (e) {
      emit(BookmarkError('Failed to load bookmarks'));
    }
  }

  Future<void> _onAddBookmark(AddBookmark event, Emitter<BookmarkState> emit) async {
    try {
      if (!_bookmarkedArticles.any((a) => a.url == event.article.url)) {
        await _bookmarkRepository.addBookmark(event.article);
        _bookmarkedArticles = await _bookmarkRepository.fetchBookmarks();
        emit(BookmarkLoaded(List.from(_bookmarkedArticles)));
      }
    } catch (e) {
      emit(BookmarkError('Failed to add bookmark'));
    }
  }

  Future<void> _onRemoveBookmark(RemoveBookmark event, Emitter<BookmarkState> emit) async {
    try {
      await _bookmarkRepository.removeBookmark(event.article);
      _bookmarkedArticles = await _bookmarkRepository.fetchBookmarks();
      emit(BookmarkLoaded(List.from(_bookmarkedArticles)));
    } catch (e) {
      emit(BookmarkError('Failed to remove bookmark'));
    }
  }

  void _onSearchBookmarkedNews(
      SearchBookmarkedNews event, Emitter<BookmarkState> emit) {
    final filteredNews = _bookmarkedArticles
        .where((news) => news.title
            .toLowerCase()
            .contains(event.query.toLowerCase()))
        .toList();
    emit(BookmarkLoaded(filteredNews));
  }
}
