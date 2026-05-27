import 'dart:convert';

import 'package:dowld/constrant/constrant.dart';
import 'package:http/http.dart' as http;

import '../modal/aiAgentModal.dart';

class AiAgentRepository {

  Future<AiAgentModel> sendMessageToAgent(String message) async {
    try {
      final response = await http.post(
        Uri.parse(AppConfig.AiAgentEndpoint),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({"userMessage": message}),
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = jsonDecode(response.body);
        return AiAgentModel.fromJson(data);
      } else {
        throw Exception("Server par error aaya hai: ${response.statusCode}");
      }
    } catch (e) {
      throw Exception("Backend se connect nahi ho paya: $e");
    }
  }
}