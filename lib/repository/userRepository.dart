import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:dowld/modal/userModal.dart';

import '../constrant/constrant.dart';

class UserRepository {
  Future<UserModel> loginUser(UserModel user) async {
    try {
      final response = await http.post(
        Uri.parse(AppConfig.loginEndpoint),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode(user.toJson()),
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        final data = jsonDecode(response.body);
        return UserModel.fromJson(data['data']);
      } else {
        throw Exception("Failed to login: ${response.body}");
      }
    } catch (e) {
      throw Exception("Connection Error: $e");
    }
  }
}