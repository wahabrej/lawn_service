import 'dart:convert';
import 'package:flutter/cupertino.dart';
import 'package:http/http.dart' as http;
import 'package:lawn_lemur/cors/constants/api_endpoints.dart';
import 'package:lawn_lemur/cors/services/token_storage.dart';
import '../../model/voucher_model.dart';

class ApplyVoucherProvider extends ChangeNotifier {
  bool _isLoading = false;
  String? _errorMessage;
  String? _successMessage;
  VoucherModel? _voucherModel;

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  String? get successMessage => _successMessage;
  VoucherModel? get voucherModel => _voucherModel;

  Future<void> applyVoucher(String voucherCode, String appointmentId) async {
    _isLoading = true;
    _errorMessage = null;
    _successMessage = null;
    _voucherModel = null;
    notifyListeners();

    final token = await TokenStorage().getToken();
    final url = Uri.parse(ApiEndpoints.mower_voucher_apply);
    final body = jsonEncode({
      "voucherCode": voucherCode,
      "appointmentId": appointmentId,
    });

    try {
      final response = await http.post(
        url,
        body: body,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        final json = jsonDecode(response.body);
        _voucherModel = VoucherModel.fromJson(json);
        _successMessage = json['message'] ?? 'Voucher applied successfully.';
        debugPrint(" Voucher applied: $_successMessage");
        debugPrint(
          "Discount: ${_voucherModel?.discountAmount}, Final Price: ${_voucherModel?.discountedPrice}",
        );
      } else {
        _errorMessage = 'Failed to apply voucher. Code: ${response.statusCode}';
        debugPrint(" $_errorMessage");
      }
    } catch (error) {
      _errorMessage = 'Exception: $error';
      debugPrint("🔥 $_errorMessage");
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
