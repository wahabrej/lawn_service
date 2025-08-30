import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:lawn_lemur/cors/constants/api_endpoints.dart';

import 'package:lawn_lemur/cors/services/stripe_account_id_storage.dart';
import 'package:lawn_lemur/cors/services/token_storage.dart';

import '../../../data/model/withdraw/withdraw_balance_response.dart';

class WithdrawMoneyViewModel extends ChangeNotifier {
  bool isLoading = false;
  String? message;
  String? transferId;
  String? error;

  Future<void> withdrawMoney(BuildContext context, double amount) async {
    isLoading = true;
    error = null;
    message = null;
    notifyListeners();

    try {
      final token = await TokenStorage().getToken();
      if (token == null) throw Exception("No auth token found.");

      final stripeAcctId = await StripeAccountIdStorage().getStripeAccountId();
      if (stripeAcctId == null) throw Exception("Stripe account not connected.");

      final uri = Uri.parse("${ApiEndpoints.baseUrl}/api/payments/stripe/withdraw-money");
      final resp = await http.post(
        uri,
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          'stripeAccountId': stripeAcctId,
          'amount': amount,
        }),
      );

      debugPrint("withdraw money response: ${resp.body}");

      if (resp.statusCode == 200) {
        final body = jsonDecode(resp.body);
        final result = WithdrawBalanceResponse.fromJson(body);
        message = result.message;
        transferId = result.transferId;
      } else {
        error = "Failed: ${resp.statusCode} ${resp.reasonPhrase}";
      }
    } catch (e) {
      error = e.toString();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }


  void clear() {
    message = null;
    transferId = null;
    error = null;
    notifyListeners();
  }
}
