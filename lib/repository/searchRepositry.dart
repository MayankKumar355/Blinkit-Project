import 'dart:convert';

import 'package:http/http.dart' as http;

import '../constrant/constrant.dart';

class SearchRepository {
  Future<List<String>> getSearchSuggestions() async {   // ← remove parameter
    try {
      final response = await http.get(Uri.parse(AppConfig.searchEndpoint));
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        List<dynamic> list = data['data'] ?? [];
        return list.map((item) => item.toString()).toList();
      }
      return [" Search For Chips", " Search l,l Milk", " Search For Bread", " Search For Rice", "Search For Oil"];
    } catch (e) {
      print("Suggestions error: $e");
      return ["Search For Chips", " Search For Milk", "Search For Bread"];
    }
  }

  Future<Map<String, dynamic>> searchProducts(String query) async {
    try {
      final uri = Uri.parse(AppConfig.searchProductEndpoint).replace(
        queryParameters: {'q': query.trim(), 'query': query.trim()},
      );

      final response = await http.get(uri);

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        return {
          "success": false,
          "message": "Server error ${response.statusCode}"
        };
      }
    } catch (e) {
      print("Search error: $e");
      return {"success": false, "message": "Connection error"};
    }
  }
}