import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../../../../cors/constants/api_endpoints.dart';
import '../../../../cors/services/token_storage.dart';
import '../../../data/model/total_balance/total_balance_response.dart';

class TotalBalanceViewModel extends ChangeNotifier {
  double _balance = 0.0;
  bool _isLoading = false;
  String? _error;

  double get balance => _balance;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> fetchBalance() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final token = await TokenStorage().getToken();
      print('[DEBUG] Retrieved Token: $token');

      if (token == null) {
        _error = "Authentication token missing";
        print('[ERROR] Token is null');
        _isLoading = false;
        notifyListeners();
        return;
      }

      final url = Uri.parse('${ApiEndpoints.baseUrl}/api/users/my-balance');
      print('[DEBUG] Request URL: $url');

      final response = await http.get(
        url,
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
      );

      print('Response Status Code: ${response.statusCode}');
      print('[Response Body: ${response.body}');

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final model = TotalBalanceResponse.fromJson(data);

        if (model.wallet != null && model.wallet!.isNotEmpty) {
          _balance = model.wallet!.fold<double>(
            0.0,
                (sum, wallet) => sum + (wallet.balance?.toDouble() ?? 0.0),
          );
          print('[DEBUG] Parsed Balance: $_balance');
        } else {
          _balance = 0.0;
          print('[DEBUG] No wallet data found, balance set to 0');
        }
      } else {
        _error = "Failed to load balance: ${response.statusCode}";
        print('[ERROR] HTTP Error: $_error');
      }
    } catch (e) {
      _error = e.toString();
      print('[EXCEPTION] $e');
    }

    _isLoading = false;
    notifyListeners();
  }
}
