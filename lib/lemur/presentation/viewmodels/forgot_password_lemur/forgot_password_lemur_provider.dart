import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:lawn_lemur/cors/constants/api_endpoints.dart';

import '../../../../homeowner/data/model/forgot_password/forgot_password_response_model.dart';

class ForgotPasswordLemurProvider extends ChangeNotifier {
  bool isLoading = false;
  String? errorMessage;

  Future<void> requestForgotPasswordOtp(String email) async {
    try {
      isLoading = true;
      notifyListeners();

      final response = await http.post(
        Uri.parse('${ApiEndpoints.baseUrl}/api/users/request-forgot-password-otp'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'email': email}),
      );

      isLoading = false;

      if (response.statusCode == 200) {
        final responseData = jsonDecode(response.body);
        final forgotPasswordResponse = ForgotPasswordResponseModel.fromJson(responseData);
        errorMessage = forgotPasswordResponse.message;
        notifyListeners();
      } else {
        errorMessage = 'Failed to send OTP, please try again later.';
        notifyListeners();
      }
    } catch (error) {
      isLoading = false;
      errorMessage = 'An error occurred: $error';
      notifyListeners();
    }
  }
}
