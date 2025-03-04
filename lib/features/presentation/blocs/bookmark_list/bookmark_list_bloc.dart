import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'bookmark_list_event.dart';
import 'bookmark_list_state.dart';

class BookmarkBloc extends Bloc<BookmarkEvent, BookmarkState> {
  final String apiKey = 'da2a7aea0ad0402a858f161a02d95372';
  final String bookmarkUrl =
      'https://newsapi.org/v2/everything?q=apple&from=2025-01-27&to=2025-01-27&sortBy=popularity&apiKey=da2a7aea0ad0402a858f161a02d95372';

  List<dynamic> _bookmarkedNews = [];

  BookmarkBloc() : super(BookmarkLoading()) {
    on<FetchBookmarkedNews>(_onFetchBookmarkedNews);
    on<SearchBookmarkedNews>(_onSearchBookmarkedNews);
  }

  Future<void> _onFetchBookmarkedNews(
      FetchBookmarkedNews event, Emitter<BookmarkState> emit) async {
    emit(BookmarkLoading());

    try {
      final response = await http.get(Uri.parse(bookmarkUrl));

      if (response.statusCode == 200) {
        _bookmarkedNews = json.decode(response.body)['articles'];
        emit(BookmarkLoaded(
            bookmarks: _bookmarkedNews, filteredBookmarks: _bookmarkedNews));
      } else {
        emit(BookmarkError('Failed to load bookmarked news'));
      }
    } catch (e) {
      emit(BookmarkError('Error: $e'));
    }
  }

  void _onSearchBookmarkedNews(
      SearchBookmarkedNews event, Emitter<BookmarkState> emit) {
    final filtered = event.query.isEmpty
        ? _bookmarkedNews
        : _bookmarkedNews
            .where((news) => news['title']
                .toString()
                .toLowerCase()
                .contains(event.query.toLowerCase()))
            .toList();

    emit(BookmarkLoaded(
        bookmarks: _bookmarkedNews, filteredBookmarks: filtered));
  }
}
