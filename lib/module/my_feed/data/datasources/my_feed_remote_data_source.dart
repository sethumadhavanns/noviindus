import 'dart:convert';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;
import 'package:noviindus/module/my_feed/models/my_feed_model.dart';
// import '../models/my_feed_model.dart';

abstract class MyFeedRemoteDataSource {
  Future<List<MyFeedModel>> getMyFeeds();
}

class MyFeedRemoteDataSourceImpl implements MyFeedRemoteDataSource {
  final http.Client client;
  final FlutterSecureStorage secureStorage;

  MyFeedRemoteDataSourceImpl({
    required this.client,
    required this.secureStorage,
  });

  @override
  Future<List<MyFeedModel>> getMyFeeds() async {
    final token = await secureStorage.read(key: 'access_token');
    if (token == null) {
      throw Exception('No access token found');
    }

    final response = await client.get(
      Uri.parse('https://frijo.noviindus.in/api/my_feed'),
      headers: {'Authorization': 'Bearer $token'},
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final results = data['results'] as List;
      return results.map((e) => MyFeedModel.fromJson(e)).toList();
    } else {
      throw Exception('Failed to load feeds');
    }
  }
}
