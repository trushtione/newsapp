abstract class AuthRepository {
  Future<void> verifyCode(String verificationId, String code);
  Future<void> resendCode(String phoneNumber);
}