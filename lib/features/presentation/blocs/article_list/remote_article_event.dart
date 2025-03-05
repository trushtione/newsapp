import 'package:equatable/equatable.dart';

abstract class RemoteArticleEvent extends Equatable {
  @override
  List<Object> get props => [];
}

class FetchNews extends RemoteArticleEvent {
  final String apiUrl;

  FetchNews(this.apiUrl);

  @override
  List<Object> get props => [apiUrl];
}
