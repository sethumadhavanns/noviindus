import 'dart:io';

// import 'package:dio/dio.dart';
import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/src/client.dart';

class AddFeedRepository {
  final Dio dio;
  final FlutterSecureStorage secureStorage;

  AddFeedRepository({
    required this.dio,
    required this.secureStorage,
    required Client client,
  });

  Future<bool> addFeed({
    required File video,
    required File image,
    required String description,
    required List<int> categories,
    required void Function(int, int) onSendProgress,
  }) async {
    final token = await secureStorage.read(key: 'access_token');

    if (token == null) {
      throw Exception('No access token found');
    }

    final formData = FormData.fromMap({
      'video': await MultipartFile.fromFile(video.path),
      'image': await MultipartFile.fromFile(image.path),
      'desc': description,
      'category': categories,
    });

    final response = await dio.post(
      'https://frijo.noviindus.in/api/my_feed',
      data: formData,
      options: Options(
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'multipart/form-data',
        },
      ),
      onSendProgress: onSendProgress,
    );

    if (response.statusCode == 200 ||
        response.statusCode == 201 ||
        response.statusCode == 202) {
      return true;
    } else {
      throw Exception('Failed to add feed - ${response.statusMessage}');
    }
  }
}
