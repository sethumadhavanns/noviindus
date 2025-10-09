import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:noviindus/module/home/data/models/home_post_model.dart';
// import '../models/home_post_model.dart';

class HomeRemoteDataSource {
  final http.Client client;

  HomeRemoteDataSource({required this.client});

  Future<List<HomePostModel>> fetchHomePosts() async {
    final url = Uri.parse('https://frijo.noviindus.in/api/home');
    final response = await client.get(url);

    if (response.statusCode != 202) {
      throw Exception('Failed to fetch home posts');
    }

    final data = jsonDecode(response.body);
    final results = data['results'] as List;
    return results.map((json) => HomePostModel.fromJson(json)).toList();
  }
}
