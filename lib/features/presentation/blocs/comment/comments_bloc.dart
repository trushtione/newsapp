import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'comments_event.dart';
import 'comments_state.dart';

class CommentsBloc extends Bloc<CommentsEvent, CommentsState> {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  CommentsBloc() : super(CommentsInitial()) {
    on<LoadComments>(_onLoadComments);
    on<AddComment>(_onAddComment);
  }

  Future<void> _onLoadComments(LoadComments event, Emitter<CommentsState> emit) async {
    emit(CommentsLoading());
    try {
      QuerySnapshot snapshot = await _firestore.collection('comments')
          .orderBy('timestamp', descending: true)
          .get();
      List<Map<String, dynamic>> comments = snapshot.docs
          .map((doc) => {'id': doc.id, ...doc.data() as Map<String, dynamic>})
          .toList();
      emit(CommentsLoaded(comments));
    } catch (e) {
      emit(CommentsError("Failed to load comments: $e"));
    }
  }

  Future<void> _onAddComment(AddComment event, Emitter<CommentsState> emit) async {
    try {
      Map<String, dynamic> newComment = {
        'name': 'Anonymous',
        'comment': event.comment,
        'likes': 0,
        'replies': 0,
        'image': 'assets/default.jpg',
        'replyingTo': event.replyingTo ?? '',
        'timestamp': FieldValue.serverTimestamp(),
      };

      await _firestore.collection('comments').add(newComment);
      add(LoadComments()); 
    } catch (e) {
      emit(CommentsError("Failed to add comment: $e"));
    }
  }
}
