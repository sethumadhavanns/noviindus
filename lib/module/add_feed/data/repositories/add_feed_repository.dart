import 'dart:io';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';

class AddFeedRepository {
  final http.Client client;
  final FlutterSecureStorage secureStorage;

  AddFeedRepository({required this.client, required this.secureStorage});

  Future<bool> addFeed({
    required File video,
    required File image,
    required String description,
    required List<int> categories,
  }) async {
    final url = Uri.parse('https://frijo.noviindus.in/api/my_feed');
    final token = await secureStorage.read(key: 'access_token');

    if (token == null) {
      throw Exception('No access token found');
    }

    var request = http.MultipartRequest('POST', url);

    request.headers['Authorization'] = 'Bearer $token';

    request.files.add(
      await http.MultipartFile.fromPath(
        'video',
        video.path,
        contentType: MediaType('video', 'mp4'),
      ),
    );
    request.files.add(
      await http.MultipartFile.fromPath(
        'image',
        image.path,
        contentType: MediaType('image', 'jpeg'), // adjust mime as needed
      ),
    );

    request.fields['desc'] = description;
    request.fields['category'] = categories.toString(); // e.g., [23,24,25]

    final streamedResponse = await request.send();
    final response = await http.Response.fromStream(streamedResponse);

    if (response.statusCode == 200 ||
        response.statusCode == 201 ||
        response.statusCode == 202) {
      return true;
    } else {
      throw Exception('Failed to add feed - ${response.body}');
    }
  }
}
