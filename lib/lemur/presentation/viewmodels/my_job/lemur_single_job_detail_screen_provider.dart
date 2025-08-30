import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:lawn_lemur/cors/services/token_storage.dart';
import '../../../../cors/constants/api_endpoints.dart';
import '../../model/one_service_detail_model.dart';

class LemurSingleJobDetailScreenProvider extends ChangeNotifier {
  final TokenStorage _tokenStorage = TokenStorage();

  OneServiceDetailsModel? _service;
  bool _isLoading = false;
  String? _errorMessage;

  OneServiceDetailsModel? get service => _service;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<void> singleJobDetail(String? serviceId) async {
    if (serviceId == null) {
      _errorMessage = 'Job ID is null, exiting fetch';
      debugPrint(_errorMessage);
      return;
    }

    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    final url = Uri.parse(ApiEndpoints.get_one_service(serviceId));

    try {
      final String? accessToken = await _tokenStorage.getToken();
      debugPrint('Access Token for Service: $accessToken');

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

      debugPrint('Service Response Status: ${response.statusCode}');
      debugPrint('Service Response Body: ${response.body}');

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        _service = OneServiceDetailsModel.fromJson(data);
        debugPrint(
          'Service fetched successfully: ${_service?.service?.address}',
        );
        _errorMessage = null;
      } else {
        String errorMsg =
            'Failed to load service: Status ${response.statusCode}';
        if (response.statusCode == 401) {
          errorMsg = 'Unauthorized: Please log in or check your credentials.';
          await _tokenStorage.clearToken();
        } else if (response.statusCode == 404) {
          errorMsg = 'Service not found. Please try again later.';
        } else if (response.statusCode == 500) {
          errorMsg = 'Server error. Please try again later.';
        }
        try {
          final errorData = json.decode(response.body);
          errorMsg +=
          '\nDetails: ${errorData['message'] ?? 'No details provided'}';
        } catch (_) {
          // Non-JSON response
        }
        throw Exception(errorMsg);
      }
    } catch (e) {
      debugPrint('Error fetching service: $e');
      _errorMessage = e.toString().replaceFirst('Exception: ', '');
      _service = null;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}