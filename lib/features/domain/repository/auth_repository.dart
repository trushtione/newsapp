abstract class AuthRepository {
  Future<void> verifyPhoneCode(String verificationId, String code);
  Future<void> resendPhoneCode(String phoneNumber);
  Future<void> sendEmailOtp(String email);
  Future<void> verifyEmailOtp(String email, String otp);
}