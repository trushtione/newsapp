import 'package:news_app/export.dart';

class AuthVerificationBloc
    extends Bloc<AuthVerificationEvent, AuthVerificationState> {
  final FirebaseAuth _firebaseAuth;
  final AuthRepository authRepository;
  String? _verificationId;
  String? _email;
  String? _phoneNumber;

  AuthVerificationBloc({
    FirebaseAuth? firebaseAuth,
    required this.authRepository,
  })  : _firebaseAuth = firebaseAuth ?? FirebaseAuth.instance,
        super(AuthVerificationInitial()) {
    on<SendVerificationCode>(_onSendVerificationCode);
    on<VerifyPhoneCode>(_onVerifyPhoneCode);
    on<ResendPhoneCode>(_onResendPhoneCode);
    on<SendEmailOtp>(_onSendEmailOtp);
    on<VerifyEmailOtp>(_onVerifyEmailOtp);
    on<SendPasswordResetEmail>(_onSendPasswordResetEmail);
  }

  Future<void> _onSendVerificationCode(
      SendVerificationCode event, Emitter<AuthVerificationState> emit) async {
    emit(AuthVerificationLoading());
    _phoneNumber = event.phoneNumber;

    try {
      await _firebaseAuth.verifyPhoneNumber(
        phoneNumber: event.phoneNumber,
        verificationCompleted: (PhoneAuthCredential credential) {},
        verificationFailed: (FirebaseAuthException ex) {
          emit(AuthVerificationFailure(ex.message ?? 'Verification failed'));
        },
        codeSent: (String verificationId, int? resendToken) {
          _verificationId = verificationId;
          emit(AuthVerificationCodeSent(verificationId));
        },
        codeAutoRetrievalTimeout: (String verificationId) {
          _verificationId = verificationId;
        },
      );
    } catch (e) {
      emit(AuthVerificationFailure(e.toString()));
    }
  }

  Future<void> _onVerifyPhoneCode(
      VerifyPhoneCode event, Emitter<AuthVerificationState> emit) async {
    emit(AuthVerificationLoading());
    try {
      await authRepository.verifyPhoneCode(
          _verificationId ?? event.verificationId, event.code);
      emit(AuthVerificationSuccess("Phone verification successful"));
    } catch (e) {
      emit(AuthVerificationFailure(e.toString()));
    }
  }

  Future<void> _onResendPhoneCode(
      ResendPhoneCode event, Emitter<AuthVerificationState> emit) async {
    emit(AuthVerificationLoading());
    try {
      if (_phoneNumber == null) {
        throw Exception('No phone number to resend code to');
      }
      await authRepository.resendPhoneCode(_phoneNumber!);
      emit(AuthVerificationCodeResent(_phoneNumber!));
    } catch (e) {
      emit(AuthVerificationFailure(e.toString()));
    }
  }

  Future<void> _onSendEmailOtp(
      SendEmailOtp event, Emitter<AuthVerificationState> emit) async {
    emit(AuthVerificationLoading());
    _email = event.email;

    try {
      await authRepository.sendEmailOtp(event.email);
      emit(EmailOtpSent(event.email));
    } catch (e) {
      emit(AuthVerificationFailure(e.toString()));
    }
  }

  Future<void> _onVerifyEmailOtp(
      VerifyEmailOtp event, Emitter<AuthVerificationState> emit) async {
    emit(AuthVerificationLoading());
    try {
      if (_email == null) {
        throw Exception('No email to verify OTP for');
      }
      await authRepository.verifyEmailOtp(_email!, event.otp);
      emit(AuthVerificationSuccess("Email verification successful"));
    } catch (e) {
      emit(AuthVerificationFailure(e.toString()));
    }
  }

  Future<void> _onSendPasswordResetEmail(
      SendPasswordResetEmail event, Emitter<AuthVerificationState> emit) async {
    emit(AuthVerificationLoading());
    try {
      await authRepository.sendPasswordResetEmail(event.email);
      emit(PasswordResetEmailSent(event.email));
    } catch (e) {
      emit(AuthVerificationFailure(e.toString()));
    }
  }
}
