import 'package:equatable/equatable.dart';

abstract class AuthVerificationState extends Equatable {
  @override
  List<Object?> get props => [];
}

class AuthVerificationInitial extends AuthVerificationState {}

class AuthVerificationLoading extends AuthVerificationState {}

class AuthVerificationSuccess extends AuthVerificationState {
  final String message;
  final String? verificationId;

  AuthVerificationSuccess(this.message, {this.verificationId});

  @override
  List<Object?> get props => [message, verificationId];
}

class AuthVerificationCodeSent extends AuthVerificationState {
  final String verificationId;

  AuthVerificationCodeSent(this.verificationId);

  @override
  List<Object?> get props => [verificationId];
}

class AuthVerificationCodeResent extends AuthVerificationState {
  final String phoneNumber;

  AuthVerificationCodeResent(this.phoneNumber);

  @override
  List<Object?> get props => [phoneNumber];
}

class EmailOtpSent extends AuthVerificationState {
  final String email;

  EmailOtpSent(this.email);

  @override
  List<Object?> get props => [email];
}

class PasswordResetEmailSent extends AuthVerificationState {
  final String email;

  PasswordResetEmailSent(this.email);

  @override
  List<Object?> get props => [email];
}

class AuthVerificationFailure extends AuthVerificationState {
  final String error;

  AuthVerificationFailure(this.error);

  @override
  List<Object?> get props => [error];
}
