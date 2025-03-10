import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

import 'package:news_app/features/presentation/blocs/bookmark_list/bookmark_list_event.dart';
import 'package:news_app/features/presentation/blocs/bookmark_list/bookmark_list_state.dart';


class BookmarkBloc extends Bloc<BookmarkEvent, BookmarkState> {
  BookmarkBloc() : super(BookmarkInitial()) {
    on<FetchBookmarkedNews>(_onFetchBookmarkedNews);
    on<SearchBookmarkedNews>(_onSearchBookmarkedNews);
  }

  Future<void> _onFetchBookmarkedNews(
      FetchBookmarkedNews event, Emitter<BookmarkState> emit) async {
    emit(BookmarkLoading());
    final bookmarkUrl =
        'https://newsapi.org/v2/top-headlines?sources=techcrunch&apiKey=da2a7aea0ad0402a858f161a02d95372';

    try {
      final response = await http.get(Uri.parse(bookmarkUrl));
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        emit(BookmarkLoaded(data['articles']));
      } else {
        emit(BookmarkError('Failed to load bookmarked news'));
      }
    } catch (e) {
      emit(BookmarkError('Error: $e'));
    }
  }

  void _onSearchBookmarkedNews(
      SearchBookmarkedNews event, Emitter<BookmarkState> emit) {
    if (state is BookmarkLoaded) {
      final allNews = (state as BookmarkLoaded).bookmarkedNews;
      final filteredNews = allNews
          .where((news) => news['title']
              .toString()
              .toLowerCase()
              .contains(event.query.toLowerCase()))
          .toList();
      emit(BookmarkLoaded(filteredNews));
    }
  }
}
