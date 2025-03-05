import 'package:equatable/equatable.dart';

abstract class NewsEvent extends Equatable {
  const NewsEvent();

  @override
  List<Object> get props => [];
}

class FetchTrendingNews extends NewsEvent {}

class FetchLatestNews extends NewsEvent {}