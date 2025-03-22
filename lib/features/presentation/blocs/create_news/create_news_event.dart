import 'package:equatable/equatable.dart';

abstract class CreateNewsEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class TitleChanged extends CreateNewsEvent {
  final String title;

  TitleChanged(this.title);

  @override
  List<Object?> get props => [title];
}

class ContentChanged extends CreateNewsEvent {
  final String content;

  ContentChanged(this.content);

  @override
  List<Object?> get props => [content];
}

class CoverPhotoPicked extends CreateNewsEvent {
  final String coverPhotoPath;

  CoverPhotoPicked(this.coverPhotoPath);

  @override
  List<Object?> get props => [coverPhotoPath];
}

class UpdateFormFields extends CreateNewsEvent {
  final String title;
  final String content;
  final String? coverPhotoPath;

  UpdateFormFields({
    required this.title,
    required this.content,
    this.coverPhotoPath,
  });

  @override
  List<Object?> get props => [title, content, coverPhotoPath];
}


class PublishNews extends CreateNewsEvent {}
