import 'dart:convert';

const bool debugMode = true;

class NewsSource {
  final String name;

  NewsSource({required this.name});

  factory NewsSource.fromJson(Map<String, dynamic> json) {
    return NewsSource(
      name: json['name']?.toString() ?? 'Unknown Source',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
    };
  }
}

class NewsArticle {
  final String title;
  final String description;
  final String url;
  final String urlToImage;
  final String publishedAt;
  final NewsSource source;
  final String? category;
  final String publishedTime;

  NewsArticle({
    required this.title,
    required this.description,
    required this.url,
    required this.urlToImage,
    required this.publishedAt,
    required this.source,
    required this.category,
    required this.publishedTime,
  });

  factory NewsArticle.fromJson(Map<String, dynamic> json) {
    return NewsArticle(
      title: json['title']?.toString() ?? 'No Title',
      description: json['description']?.toString() ?? 'No Description',
      url: json['url']?.toString() ?? '',
      urlToImage: json['urlToImage']?.toString() ?? '',
      publishedAt: json['publishedAt']?.toString() ?? '',
      source: NewsSource.fromJson(json['source'] ?? {}),
      category: '', 
      publishedTime: '', 
    );
  }
  factory NewsArticle.fromMap(Map<String, dynamic> map) {
    return NewsArticle(
      title: map['title']?.toString() ?? 'No Title',
      description: map['description']?.toString() ?? 'No Description',
      url: map['url']?.toString() ?? '',
      urlToImage: map['urlToImage']?.toString() ?? '',
      publishedAt: map['publishedAt']?.toString() ?? '',
      source: map['source'] is Map<String, dynamic>
          ? NewsSource.fromJson(map['source'])
          : NewsSource(name: 'Unknown'), 
      category: map['category']?.toString(),
      publishedTime: map['publishedTime']?.toString() ?? '',
    );
  }


  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'description': description,
      'url': url,
      'urlToImage': urlToImage,
      'publishedAt': publishedAt,
      'source': source.toJson(),
      'category': category,
      'publishedTime': publishedTime,
    };
  }

  static List<NewsArticle> fromJsonList(String jsonString) {
    try {
      final Map<String, dynamic> data = json.decode(jsonString);
      if (data['articles'] is List) {
        return (data['articles'] as List)
            .map((item) => NewsArticle.fromJson(item as Map<String, dynamic>))
            .toList();
      } else {
        return [];
      }
    } catch (e) {
      if (debugMode) {
        print('Error parsing JSON: $e');
      }
      return [];
    }
  }
}