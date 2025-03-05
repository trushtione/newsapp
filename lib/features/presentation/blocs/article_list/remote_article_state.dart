import 'package:equatable/equatable.dart';

abstract class RemoteArticleState extends Equatable {
  @override
  List<Object> get props => [];
}

class NewsLoading extends RemoteArticleState {}

class NewsLoaded extends RemoteArticleState {
  final List<dynamic> articles;

  NewsLoaded(this.articles);

  @override
  List<Object> get props => [articles];
}

class NewsError extends RemoteArticleState {
  final String message;

  NewsError(this.message);

  @override
  List<Object> get props => [message];
}
