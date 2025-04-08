import 'package:google_sign_in/google_sign_in.dart';
import 'package:news_app/export.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final GoogleSignIn _googleSignIn = GoogleSignIn();

  AuthBloc() : super(AuthInitial()) {
    on<LoginSubmitted>(_onLoginSubmitted);
    on<SignupSubmitted>(_onSignupSubmitted);
    on<SignupButtonPressed>(_onSignupButtonPressed);
    on<GoogleSignInRequested>(_onGoogleSignInRequested);
    on<AuthLogoutRequested>(_onLogoutRequested);
  }

  Future<void> _onLoginSubmitted(
      LoginSubmitted event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    try {
      await _auth.signInWithEmailAndPassword(
        email: event.email,
        password: event.password,
      );
      emit(AuthSuccess());
    } on FirebaseAuthException catch (e) {
      emit(AuthFailure(e.message ?? "Login failed"));
    }
  }

  Future<void> _onSignupSubmitted(
      SignupSubmitted event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    try {
      await _auth.createUserWithEmailAndPassword(
        email: event.email,
        password: event.password,
      );
      emit(AuthSuccess());
    } on FirebaseAuthException catch (e) {
      emit(AuthFailure(e.message ?? "Signup failed"));
    }
  }
  Future<void> _onSignupButtonPressed(
      SignupButtonPressed event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    try {
      await _auth.createUserWithEmailAndPassword(
        email: event.email,
        password: event.password,
      );
      emit(AuthSuccess());
    } on FirebaseAuthException catch (e) {
      emit(AuthFailure(e.message ?? "Signup failed"));
    }
  }
  Future<void> _onGoogleSignInRequested(
    GoogleSignInRequested event, Emitter<AuthState> emit) async {
  emit(AuthLoading());
  try {
    final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();

    if (googleUser == null) {
      emit(AuthFailure("Google sign-in canceled by user"));
      return;
    }

    final GoogleSignInAuthentication googleAuth =
        await googleUser.authentication;

    if (googleAuth.accessToken == null || googleAuth.idToken == null) {
      emit(AuthFailure("Google authentication failed"));
      return;
    }

    final AuthCredential credential = GoogleAuthProvider.credential(
      accessToken: googleAuth.accessToken,
      idToken: googleAuth.idToken,
    );

    final UserCredential userCredential =
        await _auth.signInWithCredential(credential);
    final User? user = userCredential.user;

    if (user != null) {
      if (user.displayName == null || user.displayName!.isEmpty) {
        emit(AuthProfileIncomplete(user)); 
      } else {
        emit(AuthGoogleSuccess(user));
      }
    } else {
      emit(AuthFailure("Google sign-in failed. Try again."));
    }
  } catch (e) {
    emit(AuthFailure("Google sign-in error: ${e.toString()}"));
  }
}
Future<void> _onLogoutRequested(
      AuthLogoutRequested event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    try {
      await _auth.signOut(); 

     
      if (await _googleSignIn.isSignedIn()) {
        await _googleSignIn.signOut();
      }

      emit(AuthLoggedOut()); 
    } catch (e) {
      emit(AuthFailure("Logout failed: ${e.toString()}"));
    }
  }
}


