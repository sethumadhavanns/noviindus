abstract class OtpVerifiedRepository {
  Future<void> verifyOtp(String countryCode, String phone);
}
