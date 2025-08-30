import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:lawn_lemur/cors/constants/api_endpoints.dart';
import 'package:lawn_lemur/cors/services/token_storage.dart';
import '../../../../lemur/presentation/model/all_promocode_model.dart';
import '../../model/all_pending_request_model.dart';

class HomeViewmodel extends ChangeNotifier {
  bool _isLoading = false;
  bool _isPromoLoading = false;
  String? _errorMessage;
  int? _lastResponseStatus;
  final TokenStorage _tokenStorage = TokenStorage();
  PendingRequestModel? _pendingRequestModel;
  AllPromoCodeModel? _allPromoCodeModel;

  bool get isLoading => _isLoading;
  bool get isPromoLoading => _isPromoLoading;
  String? get errorMessage => _errorMessage;
  int? get lastResponseStatus => _lastResponseStatus;
  PendingRequestModel? get pendingRequestModel => _pendingRequestModel;
  AllPromoCodeModel? get allPromoCodeModel => _allPromoCodeModel;

  HomeViewmodel() {
    getpromcodemower(); // Fetch promo codes on initialization
  }

  Future<void> getAllRequest() async {
    final url = Uri.parse(ApiEndpoints.get_all_pending_request);

    try {
      final String? accessToken = await _tokenStorage.getToken();
      debugPrint('Access Token: $accessToken');

      if (accessToken == null || accessToken.isEmpty) {
        throw Exception('No authentication token found. Please log in.');
      }

      _isLoading = true;
      notifyListeners();

      final response = await http.get(
        url,
        headers: {
          'Authorization': 'Bearer $accessToken',
          'Content-Type': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        debugPrint("Request successful: ${response.body}");
        _errorMessage = null;
        _pendingRequestModel = PendingRequestModel.fromJson(
          _parseResponse(response.body),
        );
        notifyListeners();
      } else {
        _errorMessage = 'Failed to request job: ${response.statusCode} - ${response.body}';
        debugPrint('Request failed with status: ${response.statusCode} - ${response.body}');
      }
    } catch (e) {
      _errorMessage = "Error: $e";
      debugPrint('Error: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> getpromcodemower() async {
    _isPromoLoading = true;
    _errorMessage = null;
    _lastResponseStatus = null;
    notifyListeners();

    final url = Uri.parse(ApiEndpoints.get_all_promoCode_lemur);

    try {
      final accessToken = await _tokenStorage.getToken();
      debugPrint('Access Token for Promo: $accessToken');

      if (accessToken == null || accessToken.isEmpty) {
        throw Exception('No authentication token found. Please log in.');
      }

      final response = await http.get(
        url,
        headers: {
          'Authorization': 'Bearer $accessToken',
          'Content-Type': 'application/json',
        },
      );

      debugPrint('Promo Response Status: ${response.statusCode}');
      debugPrint('Promo Response Body: ${response.body}');

      _lastResponseStatus = response.statusCode;
      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        debugPrint('Fetched Promo Data: $data');
        _allPromoCodeModel = AllPromoCodeModel.fromJson(data);
        debugPrint('Parsed Promo Codes Count: ${_allPromoCodeModel?.promocodes?.length ?? 0}');
      } else {
        String errorMsg = 'Failed to load promo codes: Status ${response.statusCode}';
        if (response.statusCode == 401) { // Fixed syntax error
          errorMsg = 'Unauthorized: Please log in or check your credentials.';
          await _tokenStorage.clearToken();
        } else if (response.statusCode == 404) {
          errorMsg = 'Promo codes not found. Please try again later.';
        } else if (response.statusCode == 500) {
          errorMsg = 'Server error. Please try again later.';
        }
        try {
          final errorData = json.decode(response.body);
          errorMsg += '\nDetails: ${errorData['message'] ?? 'No details provided'}';
        } catch (_) {
          // Non-JSON response
        }
        throw Exception(errorMsg);
      }
    } catch (error) {
      debugPrint('Error fetching promo codes: $error');
      _errorMessage = error.toString().replaceFirst('Exception: ', '');
    } finally {
      _isPromoLoading = false;
      notifyListeners();
    }
  }

Map<String, dynamic> _parseResponse(String responseBody) {
  try {
    return (responseBody is String)
        ? (responseBody.isNotEmpty ? jsonDecode(responseBody) : {})
        : responseBody;
  } catch (e) {
    debugPrint('Error parsing JSON: $e');
    return {};
  }
}
}