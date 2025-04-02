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
    final newTitle = title ?? this.title;
    final newContent = content ?? this.content;
    final newCoverPhotoPath = coverPhotoPath ?? this.coverPhotoPath;

    return CreateNewsState(
      title: newTitle,
      content: newContent,
      coverPhotoPath: newCoverPhotoPath,
      isPublishButtonEnabled: isPublishButtonEnabled ??
          (newTitle.isNotEmpty && newContent.isNotEmpty && newCoverPhotoPath != null),
    );
  }

  @override
  List<Object?> get props => [title, content, coverPhotoPath, isPublishButtonEnabled];
}
