import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart'; // इसे इम्पोर्ट करें

import '../constrant/constrant.dart';
import '../modal/homeModal.dart';

class HomeRepository {
  // SharedPreferences की Keys डिफाइन करें
  static const String _cacheKey = 'cached_header_data';

  Future<HeaderDataModel> getHeaderData() async {
    final prefs = await SharedPreferences.getInstance();

    try {
      // 1. API से डेटा लाने की कोशिश करें
      final responses = await Future.wait([
        http.get(Uri.parse(AppConfig.headerEndpoint)),
        http.get(Uri.parse(AppConfig.headerLocationEndpoint)),
        http.get(Uri.parse(AppConfig.headerEstimateEndpoint)),
      ]).timeout(const Duration(seconds: 10)); // टाइमआउट जोड़ना अच्छा रहता है

      for (var response in responses) {
        if (response.statusCode != 200) {
          throw Exception("API Error");
        }
      }

      final profile = jsonDecode(responses[0].body)['data'];
      final location = jsonDecode(responses[1].body)['data']['currentLocation'];
      final estimate = jsonDecode(responses[2].body)['data'];

      // API से मिले डेटा को मॉडल में बदलें
      final freshData = HeaderDataModel.fromApi(profile, location, estimate);

      // 2. इस डेटा को Local Storage (SharedPreferences) में सेव करें
      // हम पूरे डेटा को Map बनाकर JSON स्ट्रिंग में सेव कर रहे हैं
      final Map<String, dynamic> localMap = {
        'profile': profile,
        'location': location,
        'estimate': estimate,
      };
      await prefs.setString(_cacheKey, jsonEncode(localMap));

      return freshData;
    } catch (e) {
      // 3. अगर इंटरनेट नहीं है या एरर आया, तो Local Storage चेक करें
      final String? cachedString = prefs.getString(_cacheKey);

      if (cachedString != null) {
        final cachedMap = jsonDecode(cachedString);
        return HeaderDataModel.fromApi(
          cachedMap['profile'],
          cachedMap['location'],
          cachedMap['estimate'],
        );
      }
      throw Exception("No Internet & No Cached Data: $e");
    }
  }
}