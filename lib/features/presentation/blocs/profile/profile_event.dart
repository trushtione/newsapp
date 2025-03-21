import 'dart:io';
import 'package:equatable/equatable.dart';

abstract class ProfileEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class ProfileImageChanged extends ProfileEvent {
  final File image;

  ProfileImageChanged(this.image);

  @override
  List<Object?> get props => [image];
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
class BioChanged extends ProfileEvent {
  final String bio;

  BioChanged(this.bio);

  @override
  List<Object?> get props => [bio];
}
class WebsiteChanged extends ProfileEvent {
  final String website;

  WebsiteChanged(this.website);

  @override
  List<Object?> get props => [website];
}


class SubmitProfile extends ProfileEvent {}
class LoadProfile extends ProfileEvent {}
