import 'dart:convert';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;
import 'package:news_app/features/presentation/blocs/article_list/remote_article_event.dart';
import 'package:news_app/features/presentation/blocs/article_list/remote_article_state.dart';

class RemoteArticleBloc extends Bloc<RemoteArticleEvent, RemoteArticleState> {
  RemoteArticleBloc() : super(NewsLoading()) {
    on<FetchNews>(_onFetchNews);
  }

  Future<void> _onFetchNews(FetchNews event, Emitter<RemoteArticleState> emit) async {
    try {
      final response = await http.get(Uri.parse(event.apiUrl));
      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        emit(NewsLoaded(data['articles']));
      } else {
        emit(NewsError('Failed to load news'));
      }
    } catch (e) {
      emit(NewsError('Error: ${e.toString()}'));
    }
  }
}
