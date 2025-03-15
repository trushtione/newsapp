import 'dart:io';
import 'package:equatable/equatable.dart';

class ProfileState extends Equatable {
  final String username;
  final String fullName;
  final String email;
  final String phone;
  final File? profileImage;

  const ProfileState({
    this.username = '',
    this.fullName = '',
    this.email = '',
    this.phone = '',
    this.profileImage,
  });

  ProfileState copyWith({
    String? username,
    String? fullName,
    String? email,
    String? phone,
    File? profileImage,
  }) {
    return ProfileState(
      username: username ?? this.username,
      fullName: fullName ?? this.fullName,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      profileImage: profileImage ?? this.profileImage,
    );
  }

  @override
  List<Object?> get props => [username, fullName, email, phone, profileImage];
}
