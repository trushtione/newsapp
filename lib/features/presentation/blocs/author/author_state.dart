import 'package:equatable/equatable.dart';

abstract class AuthorProfileState extends Equatable {
  @override
  List<Object> get props => [];
}

class AuthorProfileInitial extends AuthorProfileState {
  final Map<String, dynamic> authorData;

  AuthorProfileInitial({this.authorData = const {}});

  @override
  List<Object> get props => [authorData];
}

class AuthorProfileLoading extends AuthorProfileState {}

class AuthorProfileLoaded extends AuthorProfileState {
  // final List<dynamic> articles;

  // AuthorProfileLoaded(this.articles,);

  // @override
  // List<Object> get props => [articles];
  final List<dynamic> authorNews;
  final List<dynamic> recentNews;
  final Map<String, dynamic> authorData; 
   AuthorProfileLoaded(this.authorNews, this.recentNews,this.authorData);

  @override
  List<Object> get props => [authorNews, recentNews]; 
}

class AuthorProfileError extends AuthorProfileState {
  final String message;

  AuthorProfileError(this.message);

  @override
  List<Object> get props => [message];
}
