import 'dart:convert';
import 'package:dowld/constrant/constrant.dart';
import 'package:http/http.dart' as http;

import '../modal/categryModal.dart';

class CategoryRepository {
  final String baseUrl;
  final http.Client client;

  CategoryRepository({
    this.baseUrl = AppConfig.categoryHomeEndpoint,
    http.Client? client,
  }) : client = client ?? http.Client();

  Future<CategoryResponse> getHomeCategories() async {
    final uri = Uri.parse(AppConfig.categoryHomeEndpoint);
    try {
      final response = await client.get(
        uri,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      );
      if (response.statusCode == 200) {
        final jsonBody = jsonDecode(response.body) as Map<String, dynamic>;
        return CategoryResponse.fromJson(jsonBody);
      } else {
        throw Exception(
          'Failed to load categories - ${response.statusCode}\n${response.body}',
        );
      }
    } catch (e) {
      throw Exception('Error fetching categories: $e');
    }
  }

  void dispose() {
    client.close();
  }
}