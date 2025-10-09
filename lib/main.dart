import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;
import 'package:noviindus/module/add_feed/data/repositories/add_feed_repository.dart';
import 'package:noviindus/module/add_feed/domain/usecases/add_feed_usecase.dart';
import 'package:noviindus/module/add_feed/presentation/provider/add_feed_provider.dart';
import 'package:provider/provider.dart';

import 'module/category_list/data/datasources/category_remote_data_source.dart';
import 'module/category_list/data/repositories/category_repository_impl.dart';
import 'module/category_list/domain/usecases/get_category_list_usecase.dart';
import 'module/category_list/presentation/provider/category_provider.dart';
import 'module/home/data/datasources/home_remote_data_source.dart';
import 'module/home/data/repositories/home_repository_impl.dart';
import 'module/home/domain/usecases/get_home_posts_usecase.dart';
import 'module/home/presentation/provider/home_provider.dart';
import 'module/my_feed/data/datasources/my_feed_remote_data_source.dart';
import 'module/my_feed/data/repositories/my_feed_repository_impl.dart';
import 'module/my_feed/domain/usecases/get_my_feed_usecase.dart';
import 'module/my_feed/presentation/provider/my_feed_provider.dart';
import 'module/otp_verified/data/datasources/otp_verified_remote_data_source.dart';
import 'module/otp_verified/data/repositories/otp_verified_repository_impl.dart';
import 'module/otp_verified/domain/usecases/verify_otp_usecase.dart';
import 'module/otp_verified/presentation/provider/otp_provider.dart';
import 'module/otp_verified/presentation/screens/otp_verified_screen.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    final secureStorage = FlutterSecureStorage();

    final otpRemoteDataSource = OtpVerifiedRemoteDataSourceImpl(
      client: http.Client(),
      secureStorage: secureStorage,
    );
    final otpRepository = OtpVerifiedRepositoryImpl(
      remoteDataSource: otpRemoteDataSource,
    );
    final verifyOtpUseCase = VerifyOtpUseCase(repository: otpRepository);

    final homeRemoteDataSource = HomeRemoteDataSource(client: http.Client());
    final homeRepository = HomeRepositoryImpl(
      remoteDataSource: homeRemoteDataSource,
    );
    final getHomePostsUseCase = GetHomePostsUseCase(repository: homeRepository);
    final homeProvider = HomeProvider(getPostsUseCase: getHomePostsUseCase);

    final categoryRemoteDataSource = CategoryRemoteDataSource(
      client: http.Client(),
    );
    final categoryRepository = CategoryRepositoryImpl(
      remoteDataSource: categoryRemoteDataSource,
    );
    final getCategoryListUseCase = GetCategoryListUseCase(
      repository: categoryRepository,
    );
    final categoryProvider = CategoryProvider(
      getCategoryListUseCase: getCategoryListUseCase,
    );
    final dio = Dio();
    final addFeedRepository = AddFeedRepository(
      dio: dio,
      client: http.Client(),
      secureStorage: secureStorage,
    );
    final addFeedUseCase = AddFeedUseCase(repository: addFeedRepository);
    final addFeedProvider = AddFeedProvider(addFeedUseCase: addFeedUseCase);

    // MyFeed module setup
    final myFeedRemoteDataSource = MyFeedRemoteDataSourceImpl(
      client: http.Client(),
      secureStorage: secureStorage,
    );
    final myFeedRepository = MyFeedRepositoryImpl(
      remoteDataSource: myFeedRemoteDataSource,
    );
    final getMyFeedUseCase = GetMyFeedUseCase(repository: myFeedRepository);
    final myFeedProvider = MyFeedProvider(getMyFeedUseCase: getMyFeedUseCase);

    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => OtpProvider(verifyOtpUseCase: verifyOtpUseCase),
        ),
        ChangeNotifierProvider(create: (_) => homeProvider),
        ChangeNotifierProvider(create: (_) => categoryProvider),
        ChangeNotifierProvider(create: (_) => addFeedProvider),
        ChangeNotifierProvider(create: (_) => myFeedProvider),
      ],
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
