import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:lawn_lemur/cors/constants/api_endpoints.dart';
import 'package:lawn_lemur/cors/services/token_storage.dart';
import '../../model/all_pending_request_model.dart';

class MyJobsProviderHomeOwner extends ChangeNotifier {
  bool _isLoading = false;
  String? _errorMessage;
  final TokenStorage _tokenStorage = TokenStorage();
  PendingRequestModel? _pendingRequestModel;

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  PendingRequestModel? get pendingRequestModel => _pendingRequestModel;

  Future<void> getAllRequest() async {
    final url = Uri.parse(ApiEndpoints.get_all_pending_request);

    try {
      final String? accessToken = await _tokenStorage.getToken();
      print('Access Token: $accessToken');

      if (accessToken == null || accessToken.isEmpty) {
        throw Exception('No authentication token found. Please log in.');
      }

      _isLoading = true;
      notifyListeners();

      // Sending GET request with the token in headers
      final response = await http.get(
        url,
        headers: {
          'Authorization': 'Bearer $accessToken',
          'Content-Type': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        print("Request successful: ${response.body}");
        _errorMessage = null;

        _pendingRequestModel = PendingRequestModel.fromJson(
          _parseResponse(response.body),
        );
        notifyListeners();

        // Print all results
        if (_pendingRequestModel != null) {
          print('Success: ${_pendingRequestModel!.success}');
          print('Message: ${_pendingRequestModel!.message}');
          if (_pendingRequestModel!.data != null) {
            print(
              'Number of Data entries: ${_pendingRequestModel!.data!.length}',
            );
            for (int i = 0; i < _pendingRequestModel!.data!.length; i++) {
              final data = _pendingRequestModel!.data![i];
              print('Data Entry $i:');
              print('  userId: ${data.userId}');
              print('  status: ${data.status}');
              print('  createdAt: ${data.createdAt}');
              print('  sId: ${data.sId}');
              print('  serviceId: ${data.serviceId}');
              print('  serviceDescription: ${data.userAddress}');
              print('  serviceAddress: ${data.status}');
              print('  servicePrice: ${data.servicePrice}');
            }
          } else {
            print('No data available in the response.');
          }
        }
      } else {
        _errorMessage =
            'Failed to request job: ${response.statusCode} - ${response.body}';
        print(
          'Request failed with status: ${response.statusCode} - ${response.body}',
        );
      }
    } catch (e) {
      _errorMessage = "Error: $e";
      print('Error: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Helper method to parse JSON response
  Map<String, dynamic> _parseResponse(String responseBody) {
    try {
      return (responseBody is String)
          ? (responseBody.isNotEmpty ? jsonDecode(responseBody) : {})
          : responseBody;
    } catch (e) {
      print('Error parsing JSON: $e');
      return {};
    }
  }

  //================================accept request api call======================
  Future<void> acceptRequest(String serviceId, String workerId) async {
    final url = Uri.parse(
      ApiEndpoints.accept_pending_request(serviceId, workerId),
    );
    final String? accessToken = await _tokenStorage.getToken();
    print('Access Token: $accessToken');

    if (accessToken == null || accessToken.isEmpty) {
      throw Exception('No authentication token found. Please log in.');
    }

    _isLoading = true;
    notifyListeners();

    try {
      final response = await http.post(
        url,
        headers: {
          'Authorization': 'Bearer $accessToken',
          'Content-Type': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        print("Request successful: ${response.body}");
        _errorMessage = null;

        _pendingRequestModel = PendingRequestModel.fromJson(
          _parseResponse(response.body),
        );
        notifyListeners();
      } else {
        _errorMessage =
            'Failed to accept request: ${response.statusCode} - ${response.body}';
        print(
          'Request failed with status: ${response.statusCode} - ${response.body}',
        );
      }
    } catch (e) {
      _errorMessage = "Error: $e";
      print('Error: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  setUserID() {}
}
