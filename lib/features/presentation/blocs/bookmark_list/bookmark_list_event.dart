import 'package:equatable/equatable.dart';

abstract class BookmarkEvent extends Equatable {
  @override
  List<Object> get props => [];
}

class FetchBookmarkedNews extends BookmarkEvent {}

class SearchBookmarkedNews extends BookmarkEvent {
  final String query;

  SearchBookmarkedNews(this.query);

  @override
  List<Object> get props => [query];
}
