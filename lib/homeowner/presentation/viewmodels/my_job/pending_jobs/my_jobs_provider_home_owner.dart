import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:lawn_lemur/cors/constants/api_endpoints.dart';
import 'package:lawn_lemur/cors/services/token_storage.dart';
import '../../../model/all_pending_request_model.dart';
import '../../../model/appointment_accept_response_data_model.dart';
import '../../../model/single_appointment_data_model.dart';

class MyJobsProviderHomeOwner extends ChangeNotifier {
  bool _isLoading = false;
  String? _errorMessage;
  final TokenStorage _tokenStorage = TokenStorage();
  PendingRequestModel? _pendingRequestModel;
  AppointmentAcceptResponseDataModel? _appointmentAcceptResponse;
  SingleApppointmentDataModel? _singleAppointmentData;

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  PendingRequestModel? get pendingRequestModel => _pendingRequestModel;
  AppointmentAcceptResponseDataModel? get appointmentAcceptResponse =>
      _appointmentAcceptResponse;
  SingleApppointmentDataModel? get singleAppointmentData =>
      _singleAppointmentData;

  // Reset state to clear stale data
  void resetState() {
    _appointmentAcceptResponse = null;
    _singleAppointmentData = null;
    _errorMessage = null;
    _isLoading = false;
    notifyListeners();
  }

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
              print('  serviceAddress: ${data.userAddress}');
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

  // Accept job request
  Future<void> acceptRequest(String serviceId, String workerId) async {
    final url = Uri.parse(
      ApiEndpoints.accept_pending_request(serviceId, workerId),
    );

    try {
      final String? accessToken = await _tokenStorage.getToken();
      if (accessToken == null || accessToken.isEmpty) {
        throw Exception('No authentication token found. Please log in.');
      }

      _isLoading = true;
      _errorMessage = null;
      notifyListeners();

      final response = await http.post(
        url,
        headers: {
          'Authorization': 'Bearer $accessToken',
          'Content-Type': 'application/json',
        },
      );

      if (response.statusCode == 201) {
        _appointmentAcceptResponse =
            AppointmentAcceptResponseDataModel.fromJson(
              jsonDecode(response.body),
            );
        notifyListeners();

        // Ensure appointment is available in the response
        if (_appointmentAcceptResponse?.appointment?.sId == null) {
          print('Appointment ID is missing in response');
        }
      } else {
        _errorMessage =
            'Failed to accept request: ${response.statusCode} - ${response.body}';
      }
    } catch (e) {
      _errorMessage = 'Error accepting request: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Fetch single appointment data
  Future<void> getSingleAppointmentData(String appointmentId) async {
    final url = Uri.parse(
      ApiEndpoints.single_appointment_data_homeowner(appointmentId),
    );

    try {
      final String? accessToken = await _tokenStorage.getToken();
      if (accessToken == null || accessToken.isEmpty) {
        throw Exception('No authentication token found. Please log in.');
      }

      _isLoading = true;
      _errorMessage = null;
      notifyListeners();

      final response = await http.get(
        url,
        headers: {
          'Authorization': 'Bearer $accessToken',
          'Content-Type': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        _singleAppointmentData = SingleApppointmentDataModel.fromJson(
          jsonDecode(response.body),
        );
        notifyListeners();
      } else {
        _errorMessage =
            'Failed to fetch appointment: ${response.statusCode} - ${response.body}';
      }
    } catch (e) {
      _errorMessage = 'Error fetching appointment: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Placeholder for setUserID
  void setUserID() {}
}
