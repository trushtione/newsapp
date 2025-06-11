import 'package:equatable/equatable.dart';

abstract class AuthVerificationEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class SendVerificationCode extends AuthVerificationEvent {
  final String phoneNumber;

  SendVerificationCode(this.phoneNumber);

  @override
  List<Object?> get props => [phoneNumber];
}

class VerifyPhoneCode extends AuthVerificationEvent {
  final String verificationId;
  final String code;

  VerifyPhoneCode(this.verificationId, this.code);

  @override
  List<Object?> get props => [verificationId, code];
}

class ResendPhoneCode extends AuthVerificationEvent {
  final String phoneNumber;

  ResendPhoneCode(this.phoneNumber);

  @override
  List<Object?> get props => [phoneNumber];
}

class SendEmailOtp extends AuthVerificationEvent {
  final String email;

  SendEmailOtp(this.email);

  @override
  List<Object?> get props => [email];
}

class VerifyEmailOtp extends AuthVerificationEvent {
  final String otp;

  VerifyEmailOtp(this.otp);

  @override
  List<Object?> get props => [otp];
}

class SendPasswordResetEmail extends AuthVerificationEvent {
  final String email;

  SendPasswordResetEmail(this.email);

  @override
  List<Object?> get props => [email];
}
