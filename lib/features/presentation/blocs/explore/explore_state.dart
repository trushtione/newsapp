import 'package:equatable/equatable.dart';
import 'package:news_app/features/data/model/news_article_model.dart';

abstract class ExploreState extends Equatable {
  const ExploreState();

  @override
  List<Object> get props => [];
}

class ExploreInitial extends ExploreState {}

class ExploreLoading extends ExploreState {}

class ExploreLoaded extends ExploreState {
  final List<Map<String, dynamic>> topicList;
  final List<NewsArticle> popularTopicNews;

  ExploreLoaded({required this.topicList, required this.popularTopicNews});

  ExploreLoaded copyWith({
    List<Map<String, dynamic>>? topicList,
    List<NewsArticle>? popularTopicNews,
  }) {
    return ExploreLoaded(
      topicList: topicList ?? this.topicList,
      popularTopicNews: popularTopicNews ?? this.popularTopicNews,
    );
  }

  @override
  List<Object> get props => [topicList, popularTopicNews];
}

class ExploreError extends ExploreState {
  final String message;

  const ExploreError(this.message);

  @override
  List<Object> get props => [message];
}
