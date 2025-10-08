import '../../domain/repositories/otp_verified_repository.dart';
import '../datasources/otp_verified_remote_data_source.dart';

class OtpVerifiedRepositoryImpl implements OtpVerifiedRepository {
  final OtpVerifiedRemoteDataSource remoteDataSource;

  OtpVerifiedRepositoryImpl({required this.remoteDataSource});

  @override
  Future<void> verifyOtp(String countryCode, String phone) {
    return remoteDataSource.verifyOtp(countryCode, phone);
  }
}
