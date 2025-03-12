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

class VerifyCode extends AuthVerificationEvent {
  final String verificationId;
  final String smsCode;
  VerifyCode(this.verificationId, this.smsCode);

  @override
  List<Object?> get props => [verificationId];
}

class ResendCode extends AuthVerificationEvent {
  final String phoneNumber;
  ResendCode(this.phoneNumber);

  @override
  List<Object?> get props => [phoneNumber];
}
class SendPasswordResetEmail extends AuthVerificationEvent {
  final String email;

  SendPasswordResetEmail(this.email);
}
