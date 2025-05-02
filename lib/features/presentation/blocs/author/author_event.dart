import 'package:equatable/equatable.dart';

abstract class AuthorProfileEvent extends Equatable {
  @override
  List<Object> get props => [];
}

class FetchAuthorNews extends AuthorProfileEvent {}

class FetchRecentNews extends AuthorProfileEvent {}
class FetchAuthorAndRecentNews extends AuthorProfileEvent {}

class RemoveNews extends AuthorProfileEvent {
  final String newsId;
  
  RemoveNews(this.newsId);
}

class UndoRemoveNews extends AuthorProfileEvent {
  final Map<String, dynamic> article;
  
  UndoRemoveNews(this.article);
}