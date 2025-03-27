import 'package:equatable/equatable.dart';

abstract class AuthorProfileState extends Equatable {
  @override
  List<Object> get props => [];
}

class AuthorProfileInitial extends AuthorProfileState {}

class AuthorProfileLoading extends AuthorProfileState {}

class AuthorProfileLoaded extends AuthorProfileState {
  final List<dynamic> articles;

  AuthorProfileLoaded(this.articles,);

  @override
  List<Object> get props => [articles];
}

class AuthorProfileError extends AuthorProfileState {
  final String message;

  AuthorProfileError(this.message);

  @override
  List<Object> get props => [message];
}
