import 'package:news_app/export.dart';

abstract class BookmarkState extends Equatable {
  @override
  List<Object> get props => [];
}

class BookmarkInitial extends BookmarkState {}

class BookmarkLoading extends BookmarkState {}

class BookmarkLoaded extends BookmarkState {
  final List<NewsArticle> bookmarkedNews;
  BookmarkLoaded(this.bookmarkedNews);

  @override
  List<Object> get props => [bookmarkedNews];
}

class BookmarkError extends BookmarkState {
  final String message;
  BookmarkError(this.message);

  @override
  List<Object> get props => [message];
}