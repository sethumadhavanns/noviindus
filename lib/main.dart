import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;
import 'package:noviindus/module/otp_verified/presentation/provider/otp_provider.dart';
import 'package:noviindus/module/otp_verified/presentation/screens/otp_verified_screen.dart';
import 'package:provider/provider.dart';

import 'module/otp_verified/data/datasources/otp_verified_remote_data_source.dart';
import 'module/otp_verified/data/repositories/otp_verified_repository_impl.dart';
// Import your domain, data classes here
import 'module/otp_verified/domain/usecases/verify_otp_usecase.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Setup dependencies bottom-up
    final secureStorage = FlutterSecureStorage();
    final remoteDataSource = OtpVerifiedRemoteDataSourceImpl(
      client: http.Client(),
      secureStorage: secureStorage,
    );
    final repository = OtpVerifiedRepositoryImpl(
      remoteDataSource: remoteDataSource,
    );
    final verifyOtpUseCase = VerifyOtpUseCase(repository: repository);

    return ChangeNotifierProvider(
      create: (_) => OtpProvider(verifyOtpUseCase: verifyOtpUseCase),
      child: ScreenUtilInit(
        designSize: const Size(392, 898),
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (context, child) {
          return MaterialApp(
            theme: ThemeData(fontFamily: 'Montserrat'),
            debugShowCheckedModeBanner: false,
            title: 'My App',
            home: const OtpVerifiedScreen(),
          );
        },
      ),
    );
  }
}
