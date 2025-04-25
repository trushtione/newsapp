import 'package:equatable/equatable.dart';
import 'package:news_app/features/data/model/news_article_model.dart';

abstract class NewsState extends Equatable {
  const NewsState();

  @override
  List<Object> get props => [];
}

class NewsInitial extends NewsState {}

class NewsLoading extends NewsState {}

class NewsLoaded extends NewsState {
  final List<NewsArticle> trendingNews;
  final List<NewsArticle> latestNews;
  final String selectedCategory;
  final String searchQuery;

  const NewsLoaded({
    required this.trendingNews,
    required this.latestNews,
    this.selectedCategory = 'All',
    this.searchQuery = '',
  });

  List<NewsArticle> get filteredTrendingNews {
    if (searchQuery.isEmpty) {
      return trendingNews.where((article) =>
          selectedCategory == 'All' || article.category == selectedCategory)
          .toList();
    } else {
      return trendingNews.where((article) =>
          article.title.toLowerCase().contains(searchQuery.toLowerCase()) &&
          (selectedCategory == 'All' || article.category == selectedCategory))
          .toList();
    }
  }

  List<NewsArticle> get filteredLatestNews {
    if (searchQuery.isEmpty) {
      return latestNews.where((article) =>
          selectedCategory == 'All' || article.category == selectedCategory)
          .toList();
    } else {
      return latestNews.where((article) =>
          article.title.toLowerCase().contains(searchQuery.toLowerCase()) &&
          (selectedCategory == 'All' || article.category == selectedCategory))
          .toList();
    }
  }

  NewsLoaded copyWith({
    List<NewsArticle>? trendingNews,
    List<NewsArticle>? latestNews,
    String? selectedCategory,
    String? searchQuery,
  }) {
    return NewsLoaded(
      trendingNews: trendingNews ?? this.trendingNews,
      latestNews: latestNews ?? this.latestNews,
      selectedCategory: selectedCategory ?? this.selectedCategory,
      searchQuery: searchQuery ?? this.searchQuery,
    );
  }

  @override
  List<Object> get props => [trendingNews, latestNews, selectedCategory, searchQuery];
}

class NewsError extends NewsState {
  final String message;

  const NewsError({required this.message});

  @override
  List<Object> get props => [message];
}
