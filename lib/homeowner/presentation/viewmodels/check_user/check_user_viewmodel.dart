import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../../../../../../cors/services/token_storage.dart';
import '../../../../../../cors/services/stripe_account_id_storage.dart';
import '../../../../cors/constants/api_endpoints.dart';
import '../../../data/model/check_user/check_user_response.dart';

class CheckUserViewModel extends ChangeNotifier {
  bool _isLoading = false;
  bool get isLoading => _isLoading;

  int _reliability = 0;
  int get reliability => _reliability;

  String? _avatarUrl;
  String? get avatarUrl => _avatarUrl;

  String? _name;
  String? get name => _name;

  Future<void> checkUser() async {
    _setLoading(true);
    try {
      final token = await TokenStorage().getToken();
      if (token == null) throw Exception("Token not found");

      final resp = await http.get(
        Uri.parse('${ApiEndpoints.baseUrl}/api/users/check'),
        headers: {'Authorization': 'Bearer $token'},
      );
      debugPrint("Check user response: ${resp.body}");

      if (resp.statusCode == 200) {
        final data = json.decode(resp.body);
        final userResp = CheckUserResponse.fromJson(data);
        final user = userResp.user;
        if (user != null) {
          _reliability = user.reliability ?? 0;
          _avatarUrl = user.avatar ?? "";
          _name = user.name ?? "";
          // Add debugging to verify values after parsing
          debugPrint("Parsed user.name: $_name");
          debugPrint("Parsed user.avatar: $_avatarUrl");
          final stripeId = user.stripeAccountId;
          if (stripeId != null && stripeId.isNotEmpty) {
            await StripeAccountIdStorage().saveStripeAccountId(stripeId);
          }
        } else {
          debugPrint("User object is null in response");
        }
        notifyListeners();
      } else {
        throw Exception("User check failed: ${resp.statusCode}");
      }
    } catch (e) {
      debugPrint("Check user error: $e");
    } finally {
      _setLoading(false);
      notifyListeners(); // Ensure notifyListeners is called to update UI
    }
  }

  void _setLoading(bool v) {
    _isLoading = v;
    notifyListeners();
  }
}