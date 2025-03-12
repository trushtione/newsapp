// import 'package:bloc/bloc.dart';
// import 'package:news_app/features/presentation/blocs/verification/verification_event.dart';
// import 'package:news_app/features/presentation/blocs/verification/verification_state.dart';
// import 'package:news_app/features/data/repository/auth_repository_impl.dart';

// class VerificationBloc extends Bloc<VerificationEvent, VerificationState> {
//   final AuthRepository authRepository;

//   VerificationBloc({required this.authRepository}) : super(VerificationInitial()) {
//     on<VerifyCode>(_onVerifyCode);
//     on<ResendCode>(_onResendCode);
//   }

//   Future<void> _onVerifyCode(VerifyCode event, Emitter<VerificationState> emit) async {
//     emit(VerificationLoading());
//     try {
//       await authRepository.verifyCode(event.verificationId);
//       emit(VerificationSuccess());
//     } catch (e) {
//       emit(VerificationFailure(e.toString()));
//     }
//   }

//   Future<void> _onResendCode(ResendCode event, Emitter<VerificationState> emit) async {
//     emit(VerificationLoading());
//     try {
//       await authRepository.resendCode(event.phoneNumber);
//       emit(VerificationSuccess());
//     } catch (e) {
//       emit(VerificationFailure(e.toString()));
//     }
//   }
// }