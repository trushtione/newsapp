import 'package:equatable/equatable.dart';

class BookmarkState extends Equatable {
  @override
  List<Object> get props => [];
}

class BookmarkLoading extends BookmarkState {}

class BookmarkLoaded extends BookmarkState {
  final List<dynamic> bookmarks;
  final List<dynamic> filteredBookmarks;

  BookmarkLoaded({required this.bookmarks, required this.filteredBookmarks});

  @override
  List<Object> get props => [bookmarks, filteredBookmarks];
}

class BookmarkError extends BookmarkState {
  final String message;

  BookmarkError(this.message);

  @override
  List<Object> get props => [message];
}
