// import 'package:bloc/bloc.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'signup_event.dart';
// import 'signup_state.dart';

// class SignupBloc extends Bloc<SignupEvent, SignupState> {
//   final FirebaseAuth _auth;

//   SignupBloc({required FirebaseAuth auth})
//       : _auth = auth,
//         super(SignupInitial()) {
//     on<SignupButtonPressed>(_onSignupRequested);
//   }

//   Future<void> _onSignupRequested(
//       SignupButtonPressed event, Emitter<SignupState> emit) async {
//     emit(SignupLoading());
//     try {
//       await _auth.createUserWithEmailAndPassword(
//         email: event.email,
//         password: event.password,
//       );
//       emit(SignupSuccess());
//     } on FirebaseAuthException catch (e) {
//       emit(SignupFailure(error: e.message ?? 'An unknown error occurred'));
//     }
//   }
// }