import 'package:firebase_auth/firebase_auth.dart';
import 'package:injectable/injectable.dart';

@singleton
class AuthRepository {
  final FirebaseAuth _firebaseAuth;
  String? _verificationId;
  
  AuthRepository({FirebaseAuth? firebaseAuth})
      : _firebaseAuth = firebaseAuth ?? FirebaseAuth.instance;

  Stream<User?> get authStateChanges => _firebaseAuth.authStateChanges();

  // Future<void> logout() async {
  //   await _firebaseAuth.signOut();
  // }

  Future<void> verifyPhoneNumber(
    String phoneNumber, {
    required Function(String verificationId) codeSentCallback,
    required Function(FirebaseAuthException e) verificationFailedCallback,
    required Function() autoVerificationSuccessCallback,
  }) async {
    await _firebaseAuth.verifyPhoneNumber(
      phoneNumber: phoneNumber,
      verificationCompleted: (PhoneAuthCredential credential) async {
        await _firebaseAuth.signInWithCredential(credential);
        autoVerificationSuccessCallback();
      },
      verificationFailed: (FirebaseAuthException e) {
        verificationFailedCallback(e);
      },
      codeSent: (String verificationId, int? resendToken) {
        _verificationId = verificationId;
        codeSentCallback(verificationId);
      },
      codeAutoRetrievalTimeout: (String verificationId) {
        _verificationId = verificationId;
      },
    );
  }

  Future<void> verifyCode(String verificationId,String code) async {
    if (_verificationId == null) throw Exception("Verification ID is null");
    
    final credential = PhoneAuthProvider.credential(
      verificationId: _verificationId!,
      smsCode: code,
    );
    await _firebaseAuth.signInWithCredential(credential);
  }

  Future<void> resendCode(String phoneNumber) async {
    await verifyPhoneNumber(
      phoneNumber,
      codeSentCallback: (verificationId) {
        _verificationId = verificationId;
      },
      verificationFailedCallback: (e) {
        throw e;
      },
      autoVerificationSuccessCallback: () {},
    );
  }


  Future<void> sendPasswordResetEmail(String email) async {
    await _firebaseAuth.sendPasswordResetEmail(email: email);
  }
}
