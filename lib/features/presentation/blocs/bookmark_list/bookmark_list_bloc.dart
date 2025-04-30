import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:http/http.dart' as http;
import 'package:news_app/features/data/model/news_article_model.dart';
import 'dart:convert';

import 'package:news_app/features/presentation/blocs/bookmark_list/bookmark_list_event.dart';
import 'package:news_app/features/presentation/blocs/bookmark_list/bookmark_list_state.dart';


class BookmarkBloc extends Bloc<BookmarkEvent, BookmarkState> {
  // In-memory list of bookmarks
  final List<NewsArticle> _bookmarkedArticles = [];

  BookmarkBloc() : super(BookmarkInitial()) {
    on<FetchBookmarkedNews>(_onFetchBookmarkedNews);
    on<SearchBookmarkedNews>(_onSearchBookmarkedNews);
    on<AddBookmark>(_onAddBookmark);
    on<RemoveBookmark>(_onRemoveBookmark);
  }

  void _onFetchBookmarkedNews(
      FetchBookmarkedNews event, Emitter<BookmarkState> emit) async {
    emit(BookmarkLoading());
    emit(BookmarkLoaded(List.from(_bookmarkedArticles)));
  }

  void _onAddBookmark(AddBookmark event, Emitter<BookmarkState> emit) {
    if (!_bookmarkedArticles.any((a) => a.url == event.article.url)) {
      _bookmarkedArticles.add(event.article);
    }
    emit(BookmarkLoaded(List.from(_bookmarkedArticles)));
  }

  void _onRemoveBookmark(RemoveBookmark event, Emitter<BookmarkState> emit) {
    _bookmarkedArticles.removeWhere((a) => a.url == event.article.url);
    emit(BookmarkLoaded(List.from(_bookmarkedArticles)));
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
