import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:lawn_lemur/cors/constants/api_endpoints.dart';
import 'package:lawn_lemur/cors/services/token_storage.dart';
import '../../../model/mower_rebookpending_payble_model.dart';

class RebookRequestProvider extends ChangeNotifier {
  bool _isLoading = false;
  String? _errorMessage;
  MowerRebookPendingPaybleModel? _rebookData;

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  MowerRebookPendingPaybleModel? get rebookData => _rebookData;

  final TokenStorage _tokenStorage = TokenStorage();

  Future<void> getRebookPendingAndPayableData(String status) async {
    _isLoading = true;
    _errorMessage = null;
    _rebookData = null;
    notifyListeners();

    try {
      final accessToken = await _tokenStorage.getToken();
      if (accessToken == null) {
        throw Exception('No access token found. Please log in again.');
      }

      final url = Uri.parse(
        ApiEndpoints.mower_rebook_pending_or_payable,
      ).replace(queryParameters: {'status': status});

      final response = await http.get(
        url,
        headers: {
          'Authorization': 'Bearer $accessToken',
          'Content-Type': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (kDebugMode) {
          print('API Response: $data'); // Log response for debugging
        }
        if (data is Map<String, dynamic>) {
          _rebookData = MowerRebookPendingPaybleModel.fromJson(data);
        } else {
          throw Exception('Invalid response format: Expected JSON object');
        }
      } else {
        String errorMsg = _handleHttpError(response.statusCode, response.body);
        throw Exception(errorMsg);
      }
    } catch (e, stackTrace) {
      _errorMessage = e.toString().replaceFirst('Exception: ', '');
      // if (_errorMessage.contains('type \'String\' is not a subtype of type \'Null\'')) {
      //   _errorMessage = 'Invalid data format received from server. Please contact support.';
      // }
      if (kDebugMode) {
        print('Error fetching rebook data: $_errorMessage');
        print('Stack trace: $stackTrace'); // Log stack trace for debugging
      }
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  String _handleHttpError(int statusCode, String responseBody) {
    try {
      final errorData = jsonDecode(responseBody);
      final serverMessage = errorData['message'] ?? errorData['error'];
      if (serverMessage is String && serverMessage.isNotEmpty) {
        return serverMessage;
      }
    } catch (_) {
      // Fallback to generic messages if response body is not JSON or has no message
    }

    switch (statusCode) {
      case 400:
        return 'Bad request: Invalid status parameter';
      case 401:
        return 'Unauthorized: Please log in again';
      case 403:
        return 'Forbidden: You do not have permission';
      case 404:
        return 'No rebook data found';
      case 500:
        return 'Server error: Please try again later';
      default:
        return 'Failed to fetch rebook data: HTTP $statusCode';
    }
  }

  /// Clears the current state (useful for resetting or logging out).
  void clear() {
    _isLoading = false;
    _errorMessage = null;
    _rebookData = null;
    notifyListeners();
  }
}