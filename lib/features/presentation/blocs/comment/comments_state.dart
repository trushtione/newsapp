import 'package:equatable/equatable.dart';

abstract class CommentsState extends Equatable {
  @override
  List<Object?> get props => [];
}

class CommentsInitial extends CommentsState {}

class CommentsLoaded extends CommentsState {
  final List<Map<String, dynamic>> comments;

  CommentsLoaded(this.comments);

  @override
  List<Object?> get props => [comments];
}
