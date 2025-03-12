// import 'package:news_app/export.dart';
// import 'package:news_app/features/presentation/blocs/login/login_event.dart';
// import 'package:news_app/features/presentation/blocs/login/login_state.dart';
// class LoginBloc extends Bloc<LoginEvent, LoginState> {
//   final FirebaseAuth _auth = FirebaseAuth.instance;

//   LoginBloc() : super(LoginInitial()) {
//     on<LoginSubmitted>(_onLoginSubmitted);
//   }

//   Future<void> _onLoginSubmitted(
//       LoginSubmitted event, Emitter<LoginState> emit) async {
//     emit(LoginLoading());
//     try {
//       await _auth.signInWithEmailAndPassword(
//         email: event.email,
//         password: event.password,
//       );
//       emit(LoginSuccess());
//     } on FirebaseAuthException catch (e) {
//       emit(LoginFailure(e.message ?? "Login failed"));
//     }
//   }
// }