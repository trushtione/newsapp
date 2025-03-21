import 'dart:io';
import 'package:equatable/equatable.dart';

class ProfileState extends Equatable {
  final File? profileImage;
  final String username;
  final String fullName;
  final String email;
  final String phone;
  final String bio;
  final String website;
  final bool isSubmitting;
  final String? errorMessage;

  ProfileState({
    this.profileImage,
    this.username = '',
    this.fullName = '',
    this.email = '',
    this.phone = '',
    this.bio = '',
    this.website = '',
    this.isSubmitting = false,
    this.errorMessage,
  });

  ProfileState copyWith({
    File? profileImage,
    String? username,
    String? fullName,
    String? email,
    String? phone,
    String? bio,
    String? website,
    bool? isSubmitting,
    String? errorMessage,
  }) {
    return ProfileState(
      profileImage: profileImage ?? this.profileImage,
      username: username ?? this.username,
      fullName: fullName ?? this.fullName,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      bio: bio ?? this.bio,
      website: website ?? this.website,
      isSubmitting: isSubmitting ?? this.isSubmitting,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [profileImage, username, fullName, email, phone,bio,website, isSubmitting, errorMessage];
}

class ProfileSubmitting extends ProfileState {
  ProfileSubmitting() : super(isSubmitting: true);
}

class ProfileSubmitSuccess extends ProfileState {}

class ProfileSubmitFailure extends ProfileState {
  final String errorMessage;

  ProfileSubmitFailure({required this.errorMessage}) : super(errorMessage: errorMessage);
}
