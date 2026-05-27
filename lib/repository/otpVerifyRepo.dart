import 'dart:convert';
import 'package:dowld/constrant/constrant.dart';
import 'package:http/http.dart' as http;

import '../modal/otpverifyModal.dart';

class OtpRepository {

  Future<bool> requestOTP(String phoneNumber) async {
    final response = await http.post(
      Uri.parse(AppConfig.OtpRequestEndpoint),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({"phoneNumber": phoneNumber}),
    );
    return response.statusCode == 200;
  }

  // Step 2: Verify OTP
  Future<OtpModal> verifyOTP(String phoneNumber, String otp) async {
    final response = await http.post(
      Uri.parse(AppConfig.OtpVerifyEndpoint),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({"phoneNumber": phoneNumber, "otp": otp}),
    );

    if (response.statusCode == 200) {
      return OtpModal.fromJson(jsonDecode(response.body));
    } else {
      throw Exception("Invalid OTP or Server Error");
    }
  }
}