import 'package:equatable/equatable.dart';
import 'package:news_app/features/data/model/news_article_model.dart';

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

class AddBookmark extends BookmarkEvent {
  final NewsArticle article;
  AddBookmark(this.article);
  @override
  List<Object> get props => [article];
}

class RemoveBookmark extends BookmarkEvent {
  final NewsArticle article;
  RemoveBookmark(this.article);
  @override
  List<Object> get props => [article];
}