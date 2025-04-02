import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/features/presentation/blocs/create_news/create_news_event.dart';
import 'package:news_app/features/presentation/blocs/create_news/create_news_state.dart';
class CreateNewsBloc extends Bloc<CreateNewsEvent, CreateNewsState> {
  CreateNewsBloc() : super(const CreateNewsState()) {
    on<TitleChanged>((event, emit) {
      emit(state.copyWith(title: event.title));
    });

    on<ContentChanged>((event, emit) {
      emit(state.copyWith(content: event.content));
    });

    on<CoverPhotoPicked>((event, emit) {
      emit(state.copyWith(coverPhotoPath: event.coverPhotoPath));
    });

    on<PublishNews>((event, emit) {
    });
    on<UpdateFormFields>((event, emit) {
      emit(state.copyWith(
        title: event.title ?? state.title,
        content: event.content ?? state.content,
        coverPhotoPath: event.coverPhotoPath ?? state.coverPhotoPath,
      ));
    });
  }
  }

