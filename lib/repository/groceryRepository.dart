import 'dart:convert';
import 'package:dowld/constrant/constrant.dart';
import 'package:dowld/modal/groceryModal.dart';
import 'package:http/http.dart' as http;

class GroceryRepository {
  Future<List<GroceryModal>> fetchGrocery() async {
    try {
      print("Calling API: ${AppConfig.groceryEndpoint}");
      final response = await http.get(Uri.parse(AppConfig.groceryEndpoint));

      if (response.statusCode == 200) {
        final decodedData = json.decode(response.body);
        print("API Response: $decodedData");

        List<dynamic> dataList = [];

        if (decodedData is List) {
          dataList = decodedData;
        }
        else if (decodedData is Map && decodedData.containsKey('data')) {
          dataList = decodedData['data'];
        }
        else if (decodedData is Map && decodedData.containsKey('categories')) {
          dataList = decodedData['categories'];
        }

        if (dataList.isEmpty) {
          print("Warning: API returned an empty list");
          return [];
        }

        return dataList.map((item) => GroceryModal.fromJson(item)).toList();
      } else {
        throw Exception("Server Error: ${response.statusCode}");
      }
    } catch (e) {
      print("Repository Error: $e");
      throw Exception("Failed to fetch grocery: $e");
    }
  }
}