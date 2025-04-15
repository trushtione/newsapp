part of 'news_source_bloc.dart';

abstract class NewsSourceState extends Equatable {
  final List<Map<String, dynamic>> newsSources;
  NewsSourceState({required this.newsSources});

  @override
  List<Object?> get props => [newsSources];
}

class NewsSourceLoaded extends NewsSourceState {
  NewsSourceLoaded({required List<Map<String, dynamic>> newsSources})
      : super(newsSources: newsSources);
}

