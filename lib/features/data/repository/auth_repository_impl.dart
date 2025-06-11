import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:injectable/injectable.dart';
import 'package:news_app/export.dart';

@singleton
class AuthRepository {
  final FirebaseAuth _firebaseAuth;
  final FirebaseFirestore _firestore;
  String? _verificationId;

  AuthRepository({
    FirebaseAuth? firebaseAuth,
    FirebaseFirestore? firestore,
  })  : _firebaseAuth = firebaseAuth ?? FirebaseAuth.instance,
        _firestore = firestore ?? FirebaseFirestore.instance;

  Stream<User?> get authStateChanges => _firebaseAuth.authStateChanges();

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
      verificationFailed: verificationFailedCallback,
      codeSent: (String verificationId, int? resendToken) {
        _verificationId = verificationId;
        codeSentCallback(verificationId);
      },
      codeAutoRetrievalTimeout: (String verificationId) {
        _verificationId = verificationId;
      },
    );
  }

  Future<void> verifyPhoneCode(String verificationId, String code) async {
    if (_verificationId == null) throw Exception("Verification ID is null");

    final credential = PhoneAuthProvider.credential(
      verificationId: _verificationId!,
      smsCode: code,
    );
    await _firebaseAuth.signInWithCredential(credential);
  }

  Future<void> resendPhoneCode(String phoneNumber) async {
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

  Future<void> sendEmailOtp(String email) async {
    final otp = (100000 + DateTime.now().millisecondsSinceEpoch % 900000)
        .toString()
        .substring(0, 6);

    await _firestore.collection('email_otps').doc(email).set({
      'otp': otp,
      'expiresAt': FieldValue.serverTimestamp(),
      'createdAt': FieldValue.serverTimestamp(),
    });

    print('OTP for $email: $otp');
  }

  Future<void> verifyEmailOtp(String email, String otp) async {
    final doc = await _firestore.collection('email_otps').doc(email).get();

    if (!doc.exists) {
      throw FirebaseAuthException(
        code: 'invalid-otp',
        message: 'No OTP found for this email',
      );
    }

    final data = doc.data()!;
    final storedOtp = data['otp'] as String?;
    final expiresAt = (data['expiresAt'] as Timestamp?)?.toDate();

    if (storedOtp == null || storedOtp != otp) {
      throw FirebaseAuthException(
        code: 'invalid-otp',
        message: 'Invalid OTP',
      );
    }

    if (expiresAt != null && DateTime.now().isAfter(expiresAt)) {
      throw FirebaseAuthException(
        code: 'otp-expired',
        message: 'OTP has expired',
      );
    }

    await _firestore.collection('email_otps').doc(email).delete();
  }

  Future<void> sendPasswordResetEmail(String email) async {
    await _firebaseAuth.sendPasswordResetEmail(email: email);
  }
}
