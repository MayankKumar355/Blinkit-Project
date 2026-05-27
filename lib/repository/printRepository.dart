import 'dart:convert';
import 'package:dowld/constrant/constrant.dart';
import 'package:http/http.dart' as http;
import 'package:flutter/foundation.dart'; // kIsWeb ke liye
import 'package:file_picker/file_picker.dart'; // PlatformFile ke liye
import '../modal/printModal.dart';

class PrintRepository {
  // Hum ab String filePath ki jagah PlatformFile pass karenge
  Future<PrintResponseModel> uploadDocument(PlatformFile file) async {
    try {
      var request = http.MultipartRequest('POST', Uri.parse(AppConfig.printEndpoint));

      if (kIsWeb) {
        // --- For Web ---
        // Web par bytes use hote hain
        request.files.add(http.MultipartFile.fromBytes(
          'document',
          file.bytes!,
          filename: file.name,
        ));
      } else {
        // --- For Mobile ---
        // Mobile par path use hota hai
        request.files.add(await http.MultipartFile.fromPath(
          'document',
          file.path!,
        ));
      }

      var streamedResponse = await request.send();
      var response = await http.Response.fromStream(streamedResponse);

      if (response.statusCode == 200 || response.statusCode == 201) {
        return PrintResponseModel.fromJson(jsonDecode(response.body));
      } else {
        throw Exception("Upload failed with status: ${response.statusCode}");
      }
    } catch (e) {
      throw Exception("Error uploading file: $e");
    }
  }
}