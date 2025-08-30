import 'dart:convert';
import 'package:flutter/cupertino.dart';
import 'package:http/http.dart' as http;
import '../../../../../cors/constants/api_endpoints.dart';
import '../../../../../cors/services/token_storage.dart';
import '../../../../../homeowner/presentation/model/all_pending_request_model.dart';
import '../../../model/all_pending_jobs_lemur_model.dart';

class PendingJobsProviderLemur extends ChangeNotifier {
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

  //  --------------------------Pending request lemur--------------

  AllPendingRequestLemurModel? _allPendingRequestLemurModel;
  AllPendingRequestLemurModel? get allPendingRequestLemurModel =>
      _allPendingRequestLemurModel;

  Future<void> getPendingRequestLemur() async {
    final url = Uri.parse(ApiEndpoints.all_Pending_request_lemur);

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

        _allPendingRequestLemurModel = AllPendingRequestLemurModel.fromJson(
          jsonDecode(response.body),
        );
        notifyListeners();

        if (_allPendingRequestLemurModel != null) {
          print('Success: ${_allPendingRequestLemurModel!.success}');
          print('Count: ${_allPendingRequestLemurModel!.count}');
          if (_allPendingRequestLemurModel!.data != null) {
            print(
              'Number of Data entries: ${_allPendingRequestLemurModel!.data!.length}',
            );
            for (
              int i = 0;
              i < _allPendingRequestLemurModel!.data!.length;
              i++
            ) {
              final data = _allPendingRequestLemurModel!.data![i];
              print('Data Entry $i:');
              print('  sId: ${data.sId}');
              print('  address: ${data.address}');
              print('  description: ${data.description}');
              print('  size: ${data.size}');
              print('  price: ${data.price}');
              print('  date: ${data.date}');
              print('  lawncoverphoto: ${data.lawncoverphoto}');
              print('  userId: ${data.userId}');
              print('  createdAt: ${data.createdAt}');
              print('  updatedAt: ${data.updatedAt}');
              print('  iV: ${data.iV}');
              if (data.jobrequests != null && data.jobrequests!.isNotEmpty) {
                print('  Job Requests: ${data.jobrequests!.length}');
                for (int j = 0; j < data.jobrequests!.length; j++) {
                  final jobRequest = data.jobrequests![j];
                  print('    Job Request $j:');
                  print('      userId: ${jobRequest.userId}');
                  print('      status: ${jobRequest.status}');
                  print('      createdAt: ${jobRequest.createdAt}');
                  print('      sId: ${jobRequest.sId}');
                }
              } else {
                print('  No job requests available.');
              }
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
}
