import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:lawn_lemur/cors/constants/api_endpoints.dart';
import 'package:lawn_lemur/cors/services/token_storage.dart';
import 'package:lawn_lemur/cors/services/stripe_account_id_storage.dart';
import 'package:lawn_lemur/cors/services/user_email_storage.dart';
import 'package:lawn_lemur/cors/services/user_id_storage.dart';
import 'package:lawn_lemur/cors/services/user_type_storage.dart';
import '../../../../cors/services/user_name_storage.dart';
import '../../model/lemur_auth_model.dart';

class LemurLoginScreenProvider extends ChangeNotifier {
  final TokenStorage _tokenStorage = TokenStorage();
  final UserIdStorage _userIdStorage = UserIdStorage();
  final UserNameStorage _userNameStorage = UserNameStorage();
  final UserTypeStorage _userTypeStorage = UserTypeStorage();
  final StripeAccountIdStorage _stripeAccountIdStorage = StripeAccountIdStorage();
  bool _isLoading = false;
  String? _errorMessage;
  String? _role; // Store the role
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  String? get role => _role; // Getter for role

  Future<bool> lemurLogin(String email, String password) async {
    // Input validation
    if (email.isEmpty || password.isEmpty) {
      _errorMessage = 'Email and password cannot be empty';
      notifyListeners();
      return false;
    }
    if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email)) {
      _errorMessage = 'Invalid email format';
      notifyListeners();
      return false;
    }
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final response = await http
          .post(
        Uri.parse(ApiEndpoints.lemur_login),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'email': email, 'password': password}),
      )
          .timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final jsonData = jsonDecode(response.body);
        final loginData = LemurAuthModel.fromJson(jsonData);

        if (loginData.token == null || loginData.user == null) {
          _errorMessage = 'Invalid response: Missing token or user data';
          _isLoading = false;
          notifyListeners();
          return false;
        }


        debugPrint("user name is ${loginData.user!.name}");
        debugPrint("user email is ${loginData.user!.email}");
        debugPrint("user address is ${loginData.user!.address}");
        _role = loginData.user!.role ?? 'unknown'; // Set the role
        await _tokenStorage.saveToken(loginData.token!);
        await _userIdStorage.saveUserId(loginData.user!.sId!);
        await _userNameStorage.saveUserName(loginData.user!.name!);
        await _userTypeStorage.saveUserType(loginData.user!.role ?? 'unknown');
        await UserEmailStorage.saveUserEmail(
          loginData.user!.email!,
        );
        await _stripeAccountIdStorage.saveStripeAccountId(
          loginData.user!.stripeAccountId ?? '',
        );

        _isLoading = false;
        notifyListeners();
        return true;
      } else {
        final jsonData = jsonDecode(response.body);
        _errorMessage =
            jsonData['message'] ?? 'Login failed: ${response.statusCode}';
        _isLoading = false;
        notifyListeners();
        return false;
      }
    } catch (e) {
      _errorMessage = _handleError(e);
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  String _handleError(dynamic e) {
    if (e is http.ClientException) {
      return 'Network error: Please check your internet connection';
    } else if (e is FormatException) {
      return 'Invalid response format from server';
    } else {
      return 'An unexpected error occurred: $e';
    }
  }
}
