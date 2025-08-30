import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../../../../cors/constants/api_endpoints.dart';
import '../../../../cors/services/local_storage.dart';

class OtpVerificationProviderHomeOwner extends ChangeNotifier {
  bool isLoading = false;
  String? errorMessage;
  bool isOtpVerified = false;
  dynamic user;

  Future<void> verifyOtp(String otp, TextEditingController emailController,) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    final url = Uri.parse(ApiEndpoints.verifyEmailWithOtp);

    try {
      final sessionId = await sessionIDStorage().get();
      debugPrint("Session ID retrieved: $sessionId");
      final cookieHeader = 'connect.sid=$sessionId';

      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json', 'Cookie': cookieHeader},
        body: jsonEncode({
          "email":emailController.text.trim(),
          "otp": otp,
          "type":"email_verification"
        }),
      );
      debugPrint("STATUS CODE: ${response.statusCode}");
      debugPrint("RESPONSE BODY: ${response.body}");

      if (response.statusCode >= 200 && response.statusCode < 300) {
        final responseBody = jsonDecode(response.body);
        user = responseBody['user'];
        isOtpVerified = true;
      } else {
        final responseBody = jsonDecode(response.body);
        errorMessage = responseBody['message'] ?? 'OTP verification failed.';
      }
    } catch (e) {
      errorMessage = 'Internal error: $e';
    }

    isLoading = false;
    notifyListeners();
  }
}