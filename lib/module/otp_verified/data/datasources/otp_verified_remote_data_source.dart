import 'dart:convert';
import 'dart:developer';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;

abstract class OtpVerifiedRemoteDataSource {
  Future<void> verifyOtp(String countryCode, String phone);
}

class OtpVerifiedRemoteDataSourceImpl implements OtpVerifiedRemoteDataSource {
  final http.Client client;
  final FlutterSecureStorage secureStorage;

  OtpVerifiedRemoteDataSourceImpl({
    required this.client,
    required this.secureStorage,
  });

  @override
  Future<void> verifyOtp(String countryCode, String phone) async {
    final url = Uri.parse('https://frijo.noviindus.in/api/otp_verified');
    final response = await client.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'country_code': countryCode, 'phone': phone}),
    );

    if (response.statusCode != 202) {
      throw Exception('Failed to verify OTP');
    } else {
      final data = jsonDecode(response.body);
      final accessToken = data['token']['access'];
      final refreshToken = data['token']['refresh'];
      log(accessToken);
      // Save tokens securely
      await secureStorage.write(key: 'access_token', value: accessToken);
      await secureStorage.write(key: 'refresh_token', value: refreshToken);

      // Save or return tokens here
    }
  }
}
