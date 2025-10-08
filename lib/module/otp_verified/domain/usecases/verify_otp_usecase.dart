import '../repositories/otp_verified_repository.dart';

class VerifyOtpUseCase {
  final OtpVerifiedRepository repository;

  VerifyOtpUseCase({required this.repository});

  Future<void> execute(String countryCode, String phone) {
    return repository.verifyOtp(countryCode, phone);
  }
}
