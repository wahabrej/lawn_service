import 'package:flutter/material.dart';
import '../../../../cors/services/api_services.dart';
import '../../../data/model/recent_payout/recent_payout_response.dart';

class RecentPayoutsViewModel extends ChangeNotifier {
  final ApiService _apiService = ApiService();

  List<Data> _payouts = [];

  List<Data> get payouts => _payouts;

  bool _isLoading = false;

  bool get isLoading => _isLoading;

  Future<void> fetchRecentPayouts() async {
    _isLoading = true;
    notifyListeners();
    try {
      final response = await _apiService.get('/api/payments/one-user-all-payouts');
      debugPrint("Raw Response Data: ${response.data}");
      debugPrint("Response Type: ${response.data.runtimeType}");

      if (response.statusCode == 200) {
        final parsed = RecentPayoutResponse.fromJson(response.data);
        debugPrint("Parsed payouts count: ${parsed.data?.length ?? 0}");

        _payouts = parsed.data ?? [];
      } else {
        debugPrint("Unexpected status code: ${response.statusCode}");
      }
    } catch (e) {
      debugPrint("Error fetching payouts: $e");
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

}
