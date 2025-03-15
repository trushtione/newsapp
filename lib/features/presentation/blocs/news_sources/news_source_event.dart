part of 'news_source_bloc.dart';

abstract class NewsSourceEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class LoadNewsSources extends NewsSourceEvent {}

class FilterNewsSources extends NewsSourceEvent {
  final String query;
  FilterNewsSources(this.query);

  @override
  List<Object?> get props => [query];
}

class ToggleFollow extends NewsSourceEvent {
  final String sourceName;
  ToggleFollow(this.sourceName);

  @override
  List<Object?> get props => [sourceName];
}
