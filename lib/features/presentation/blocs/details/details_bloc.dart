import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/features/presentation/blocs/details/details_event.dart';
import 'package:news_app/features/presentation/blocs/details/details_state.dart';

class DetailsBloc extends Bloc<DetailsEvent, DetailsState> {
  DetailsBloc() : super(DetailsInitial()) {
    on<FetchDetails>((event, emit) async {
      emit(DetailsLoading());
      await Future.delayed(Duration(seconds: 2)); 
      emit(DetailsLoaded(
          "Ukraine's President Zelensky to BBC",
          'Ukrainian President Volodymyr Zelensky has accused European countries...'));
    });
  }
}
