import 'dart:io';
import 'package:equatable/equatable.dart';

abstract class ProfileEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class UsernameChanged extends ProfileEvent {
  final String username;
  UsernameChanged(this.username);
  @override
  List<Object?> get props => [username];
}

class FullNameChanged extends ProfileEvent {
  final String fullName;
  FullNameChanged(this.fullName);
  @override
  List<Object?> get props => [fullName];
}

class EmailChanged extends ProfileEvent {
  final String email;
  EmailChanged(this.email);
  @override
  List<Object?> get props => [email];
}

class PhoneChanged extends ProfileEvent {
  final String phone;
  PhoneChanged(this.phone);
  @override
  List<Object?> get props => [phone];
}

class ImagePicked extends ProfileEvent {
  final File? image;
  ImagePicked(this.image);
  @override
  List<Object?> get props => [image];
}
