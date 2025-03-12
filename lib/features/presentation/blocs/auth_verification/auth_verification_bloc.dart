import 'package:bloc/bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:news_app/features/data/repository/auth_repository_impl.dart';
import 'package:news_app/features/presentation/blocs/auth_verification/auth_verification_event.dart';
import 'package:news_app/features/presentation/blocs/auth_verification/auth_verification_state.dart';

class AuthVerificationBloc extends Bloc<AuthVerificationEvent, AuthVerificationState> {
  final FirebaseAuth _firebaseAuth;
  final AuthRepository authRepository;

  AuthVerificationBloc({
    FirebaseAuth? firebaseAuth,
    required this.authRepository,
  })  : _firebaseAuth = firebaseAuth ?? FirebaseAuth.instance,
        super(AuthVerificationInitial()) {
    on<SendVerificationCode>(_onSendVerificationCode);
    on<VerifyCode>(_onVerifyCode);
    on<ResendCode>(_onResendCode);
    on<SendPasswordResetEmail>(_onSendPasswordResetEmail);

  }

  Future<void> _onSendVerificationCode(
      SendVerificationCode event, Emitter<AuthVerificationState> emit) async {
    emit(AuthVerificationLoading());
    try {
      await _firebaseAuth.verifyPhoneNumber(
        phoneNumber: event.phoneNumber,
        verificationCompleted: (PhoneAuthCredential credential) {},
        verificationFailed: (FirebaseAuthException ex) {
          emit(AuthVerificationFailure(ex.message ?? 'Verification failed'));
        },
        codeSent: (String verificationId, int? resendToken) {
          emit(AuthVerificationCodeSent(verificationId));
        },
        codeAutoRetrievalTimeout: (String verificationId) {},
      );
    } catch (e) {
      emit(AuthVerificationFailure(e.toString()));
    }
  }

  Future<void> _onVerifyCode(VerifyCode event, Emitter<AuthVerificationState> emit) async {
    emit(AuthVerificationLoading());
    try {
      await authRepository.verifyCode(event.verificationId, event.smsCode);
      emit(AuthVerificationSuccess("Phone verification successful",""));
    } catch (e) {
      emit(AuthVerificationFailure(e.toString()));
    }
  }

  Future<void> _onResendCode(ResendCode event, Emitter<AuthVerificationState> emit) async {
    emit(AuthVerificationLoading());
    try {
      await authRepository.resendCode(event.phoneNumber);
      emit(AuthVerificationCodeSent(event.phoneNumber));
    } catch (e) {
      emit(AuthVerificationFailure(e.toString()));
    }
  }

  void _onSendPasswordResetEmail(
    SendPasswordResetEmail event, Emitter<AuthVerificationState> emit) async {
  emit(AuthVerificationLoading());
  try {
    await authRepository.sendPasswordResetEmail(event.email);
    emit(AuthVerificationSuccess("Password reset email sent",""));
  } catch (e) {
    emit(AuthVerificationFailure(e.toString()));
  }
}

}
