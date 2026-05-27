import 'dart:convert';
import 'package:dowld/constrant/constrant.dart';
import 'package:http/http.dart' as http;

import '../modal/productModal.dart';

class ProductRepository {


  Future<List<Product>> fetchBestsellers() async {
    try {
      final response = await http.get(
        Uri.parse(AppConfig.BestSellerEndpoint),
        headers: {"Content-Type": "application/json"},
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseData = jsonDecode(response.body);
        if (responseData['status'] == 'success' && responseData['data'] != null) {
          final List<dynamic> productsList = responseData['data'];
          return productsList.map((item) => Product.fromJson(item)).toList();
        }
      }
      return [];
    } catch (e) {
      throw Exception("Bestsellers load nahi ho paye: $e");
    }
  }

  Future<List<Product>> fetchProducts() async {
    try {
      final response = await http.post(
        Uri.parse(AppConfig.productGellAllEndpoint), // Android Emulator ke liye
        headers: {"Content-Type": "application/json"},
      );

      print("Response Code: ${response.statusCode}");
      print("Response Body: ${response.body}");

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseData = jsonDecode(response.body);

        // Backend se 'data' key ke andar list aa rahi hai
        if (responseData['status'] == 'success' && responseData['data'] != null) {
          final List<dynamic> productsList = responseData['data'];
          return productsList.map((item) => Product.fromJson(item)).toList();
        } else {
          return [];
        }
      } else {
        throw Exception("Server returned error: ${response.statusCode}");
      }
    } catch (e) {
      print("Error in Repository: $e");
      throw Exception("Failed to load products: $e");
    }
  }
}