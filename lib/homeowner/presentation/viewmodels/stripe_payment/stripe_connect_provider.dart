import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:lawn_lemur/cors/constants/api_endpoints.dart';

import '../../../../cors/services/token_storage.dart';
import '../../../data/model/stripe/stripe_connect_response.dart';
import '../../view/profile/bank_info/screens/stripe_connect_webview.dart';

class StripeConnectProvider extends ChangeNotifier {
  bool _isLoading = false;
  bool get isLoading => _isLoading;

  Future<void> connectStripeAccount(BuildContext context) async {
    _setLoading(true);
    try {
      final token = await TokenStorage().getToken();
      if (token == null) throw Exception("Token not found");

      final response = await http.post(
        Uri.parse('${ApiEndpoints.baseUrl}/api/payments/stripe/connect-account'),
        headers: {'Authorization': 'Bearer $token'},
      );

      debugPrint("api response: ${response.body.toString()}");

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final stripeResponse = StripeConnectResponse.fromJson(data);
        if (stripeResponse.url != null) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => StripeWebViewScreen(url: stripeResponse.url!),
            ),
          );
        } else {
          throw Exception("Stripe URL not found");
        }
      } else {
        throw Exception("Failed to connect to Stripe");
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.toString())),
      );
    } finally {
      _setLoading(false);
    }
  }

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }
}
