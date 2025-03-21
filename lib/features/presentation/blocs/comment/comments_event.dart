import 'package:equatable/equatable.dart';

abstract class CommentsEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class LoadComments extends CommentsEvent {}

class AddComment extends CommentsEvent {
  final String comment;
  final String? replyingTo;

  AddComment(this.comment, {this.replyingTo});

  @override
  List<Object?> get props => [comment, replyingTo];
}
