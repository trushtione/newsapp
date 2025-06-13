import 'package:equatable/equatable.dart';
import 'package:news_app/features/data/model/news_article_model.dart';

abstract class ExploreEvent extends Equatable {
  const ExploreEvent();
  @override
  List<Object> get props => [];
}

class FetchExploreNews extends ExploreEvent {
  const FetchExploreNews();
}

class ReportArticle extends ExploreEvent {
  final NewsArticle article;
  const ReportArticle(this.article);

  @override
  List<Object> get props => [article];
}
