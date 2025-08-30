import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:lawn_lemur/cors/constants/api_endpoints.dart';

class ResetPasswordProvider extends ChangeNotifier {
  String otp = '';
  bool isLoading = false;
  bool isPasswordVisible = false; // Visibility state for password
  bool isConfirmPasswordVisible = false; // Visibility state for confirm password

  // Update OTP
  void updateOtp(String newOtp) {
    otp = newOtp;
    notifyListeners();
  }

  // Set loading state
  void setLoading(bool loadingState) {
    isLoading = loadingState;
    notifyListeners();
  }

  // Toggle password visibility
  void togglePasswordVisibility() {
    isPasswordVisible = !isPasswordVisible;
    notifyListeners();
  }

  // Toggle confirm password visibility
  void toggleConfirmPasswordVisibility() {
    isConfirmPasswordVisible = !isConfirmPasswordVisible;
    notifyListeners();
  }

  // API call to reset the password using PATCH
  Future<void> resetPassword(String email, String password, String otp) async {
    setLoading(true);

    try {
      final response = await http.patch(
        Uri.parse('${ApiEndpoints.baseUrl}/api/users/reset-forgot-password'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'email': email,
          'password': password,
          'otp': otp,
        }),
      );

      setLoading(false);

      if (response.statusCode == 200) {
        // Handle successful response, possibly updating UI or state
      } else {
        // Handle API failure response
        throw Exception("Failed to reset password");
      }
    } catch (error) {
      setLoading(false);
      throw Exception("Failed to reset password! Try Again or Contact With Us");
    }
  }
}
