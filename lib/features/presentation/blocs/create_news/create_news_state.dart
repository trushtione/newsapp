import 'package:equatable/equatable.dart';

class CreateNewsState extends Equatable {
  final String title;
  final String content;
  final String? coverPhotoPath;
  final bool isPublishButtonEnabled;

  const CreateNewsState({
    this.title = '',
    this.content = '',
    this.coverPhotoPath,
    this.isPublishButtonEnabled = false,
  });

  CreateNewsState copyWith({
    String? title,
    String? content,
    String? coverPhotoPath,
    bool? isPublishButtonEnabled,
  }) {
    return CreateNewsState(
      title: title ?? this.title,
      content: content ?? this.content,
      coverPhotoPath: coverPhotoPath ?? this.coverPhotoPath,
      isPublishButtonEnabled:
          isPublishButtonEnabled ?? (title?.isNotEmpty == true && content?.isNotEmpty == true && coverPhotoPath != null),
    );
  }

  @override
  List<Object?> get props => [title, content, coverPhotoPath, isPublishButtonEnabled];
}
