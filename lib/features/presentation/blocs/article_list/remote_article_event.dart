import 'package:equatable/equatable.dart';

abstract class NewsEvent extends Equatable {
  @override
  List<Object> get props => [];
}

class FetchNews extends NewsEvent {
  final String apiUrl;

  FetchNews(this.apiUrl);

  @override
  List<Object> get props => [apiUrl];
}
