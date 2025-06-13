import 'package:equatable/equatable.dart';
import 'package:news_app/features/data/model/news_article_model.dart';

abstract class NewsEvent extends Equatable {
  const NewsEvent();

  @override
  List<Object> get props => [];
}

class FetchTrendingNews extends NewsEvent {}

class FetchLatestNews extends NewsEvent {
  final String? category;
  const FetchLatestNews({this.category});
  @override
  List<Object> get props => [category ?? 'all'];
}

class ChangeCategory extends NewsEvent {
  final String category;

  ChangeCategory(this.category);
}

class UpdateSelectedCategory extends NewsEvent {
  final String category;

  const UpdateSelectedCategory(this.category);

  @override
  List<Object> get props => [category];
}

class SearchNews extends NewsEvent {
  final String query;

  SearchNews(this.query);
}

enum NewsListType { trending, latest, both }

class RemoveNewsArticle extends NewsEvent {
  final NewsArticle article;
  final NewsListType listType;
  const RemoveNewsArticle(this.article, {this.listType = NewsListType.both});

  @override
  List<Object> get props => [article, listType];
}
