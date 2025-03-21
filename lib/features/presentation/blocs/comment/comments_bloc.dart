import 'package:flutter_bloc/flutter_bloc.dart';
import 'comments_event.dart';
import 'comments_state.dart';

class CommentsBloc extends Bloc<CommentsEvent, CommentsState> {
  CommentsBloc() : super(CommentsInitial()) {
    on<LoadComments>(_onLoadComments);
    on<AddComment>(_onAddComment);
  }

  List<Map<String, dynamic>> _comments = [
    {
      'name': 'Wilson Franci',
      'comment': 'Lorem Ipsum is simply dummy text.',
      'likes': 125,
      'replies': 2,
      'image': 'assets/c1.png',
    },
    {
      'name': 'Marley Botosh',
      'comment': 'Lorem Ipsum is simply dummy text.',
      'likes': 12,
      'replies': 2,
      'image': 'assets/c2.png',
    },
  ];

  void _onLoadComments(LoadComments event, Emitter<CommentsState> emit) {
    emit(CommentsLoaded(List.from(_comments)));
  }

  void _onAddComment(AddComment event, Emitter<CommentsState> emit) {
    _comments.add({
      'name': 'You',
      'comment': event.comment,
      'likes': 0,
      'replies': 0,
      'image': 'assets/default_user.png',
    });
    emit(CommentsLoaded(List.from(_comments)));
  }
}
