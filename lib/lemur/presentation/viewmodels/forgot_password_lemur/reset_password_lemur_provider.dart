import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:lawn_lemur/cors/constants/api_endpoints.dart';

class ResetPasswordLemurProvider extends ChangeNotifier {
  String otp = '';
  bool isLoading = false;
  bool isPasswordVisible = false;
  bool isConfirmPasswordVisible = false;

  void updateOtp(String newOtp) {
    otp = newOtp;
    notifyListeners();
  }

  void setLoading(bool loadingState) {
    isLoading = loadingState;
    notifyListeners();
  }

  void togglePasswordVisibility() {
    isPasswordVisible = !isPasswordVisible;
    notifyListeners();
  }

  void toggleConfirmPasswordVisibility() {
    isConfirmPasswordVisible = !isConfirmPasswordVisible;
    notifyListeners();
  }

  Future<void> resetPassword(String email, String password, String otp) async {
    setLoading(true);

    try {
      final response = await http.patch(
        Uri.parse('${ApiEndpoints.baseUrl}/api/users/reset-forgot-password'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'email': email, 'password': password, 'otp': otp}),
      );

      setLoading(false);

      if (response.statusCode == 200) {
      } else {
        throw Exception("Failed to reset password");
      }
    } catch (error) {
      setLoading(false);
      throw Exception("Failed to reset password! Try Again or Contact With Us");
    }
  }
}
