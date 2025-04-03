import 'package:equatable/equatable.dart';

abstract class AuthorProfileEvent extends Equatable {
  @override
  List<Object> get props => [];
}

class FetchAuthorNews extends AuthorProfileEvent {}

class FetchRecentNews extends AuthorProfileEvent {}
class FetchAuthorAndRecentNews extends AuthorProfileEvent {}