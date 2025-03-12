import 'package:equatable/equatable.dart';

abstract class AuthVerificationState extends Equatable {
  @override
  List<Object?> get props => [];
}

class AuthVerificationInitial extends AuthVerificationState {}

class AuthVerificationLoading extends AuthVerificationState {}

class AuthVerificationSuccess extends AuthVerificationState {
  final String verificationId;
   final String message;

  AuthVerificationSuccess(this.message, this.verificationId);

  @override
  List<Object> get props => [verificationId];
}

class AuthVerificationCodeSent extends AuthVerificationState {
  final String verificationId;
  AuthVerificationCodeSent(this.verificationId);

  @override
  List<Object?> get props => [verificationId];
}

class AuthVerificationFailure extends AuthVerificationState {
  final String error;
  AuthVerificationFailure(this.error);

  @override
  List<Object?> get props => [error];
}
