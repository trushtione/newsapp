abstract class DetailsState {}

class DetailsInitial extends DetailsState {}

class DetailsLoading extends DetailsState {}

class DetailsLoaded extends DetailsState {
  final String title;
  final String content;

  DetailsLoaded(this.title, this.content);
}

class DetailsError extends DetailsState {
  final String message;

  DetailsError(this.message);
}
