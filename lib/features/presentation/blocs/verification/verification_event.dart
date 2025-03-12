// import 'package:equatable/equatable.dart';

// abstract class VerificationEvent extends Equatable {
//   const VerificationEvent();

//   @override
//   List<Object> get props => [];
// }

// class VerifyCode extends VerificationEvent {
//   final String verificationId;
//   final String code;

//   const VerifyCode(this.verificationId, this.code);

//   @override
//   List<Object> get props => [verificationId, code];
// }

// class ResendCode extends VerificationEvent {
//   final String phoneNumber;

//   const ResendCode(this.phoneNumber);

//   @override
//   List<Object> get props => [phoneNumber];
// }