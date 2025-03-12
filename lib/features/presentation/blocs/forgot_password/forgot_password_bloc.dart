// import 'package:bloc/bloc.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:news_app/features/presentation/blocs/forgot_password/forgot_password_event.dart';
// import 'package:news_app/features/presentation/blocs/forgot_password/forgot_password_state.dart';

// class ForgotPasswordBloc extends Bloc<ForgotPasswordEvent, ForgotPasswordState> {
//   final FirebaseAuth _firebaseAuth;

//   ForgotPasswordBloc({FirebaseAuth? firebaseAuth})
//       : _firebaseAuth = firebaseAuth ?? FirebaseAuth.instance,
//         super(ForgotPasswordInitial()) {
//     on<SendVerificationCode>(_onSendVerificationCode);
//   }

//   Future<void> _onSendVerificationCode(
//       SendVerificationCode event, Emitter<ForgotPasswordState> emit) async {
//     emit(ForgotPasswordLoading());
//     try {
//       await _firebaseAuth.verifyPhoneNumber(
//         phoneNumber: event.phoneNumber,
//         verificationCompleted: (PhoneAuthCredential credential) {},
//         verificationFailed: (FirebaseAuthException ex) {
//           emit(ForgotPasswordFailure(ex.message ?? 'Verification failed'));
//         },
//         codeSent: (String verificationId, int? resendToken) {
//           emit(ForgotPasswordSuccess(verificationId));
//         },
//         codeAutoRetrievalTimeout: (String verificationId) {},
//       );
//     } catch (e) {
//       emit(ForgotPasswordFailure(e.toString()));
//     }
//   }
// }