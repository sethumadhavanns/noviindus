import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/category_model.dart';

class CategoryRemoteDataSource {
  final http.Client client;

  CategoryRemoteDataSource({required this.client});

  Future<List<CategoryModel>> fetchCategories() async {
    final url = Uri.parse('https://frijo.noviindus.in/api/category_list');
    final resp = await client.get(url);
    if (resp.statusCode != 202) throw Exception('API error');
    final data = jsonDecode(resp.body);
    final List list = data['categories'];
    return list.map((item) => CategoryModel.fromJson(item)).toList();
  }
}
