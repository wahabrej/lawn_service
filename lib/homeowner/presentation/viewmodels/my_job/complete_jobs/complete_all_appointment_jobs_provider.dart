import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../../../../../cors/constants/api_endpoints.dart';
import '../../../../../cors/services/token_storage.dart';
import '../../../model/complete_all_appointment_model.dart';
import '../../../model/one_mour_all_services_model.dart';

class CompleteAllAppointmentJobsProvider extends ChangeNotifier {
  AllCompleteAppointmentModel? _appointmentData;
  OneMourAllServiceModel? _oneMourAllServiceModel;
  bool _isLoading = false;
  String? _error;
  String? _appointmentId;
  String? _workerId;
  final TokenStorage _tokenStorage = TokenStorage();

  // Getters
  AllCompleteAppointmentModel? get appointmentData => _appointmentData;
  OneMourAllServiceModel? get oneMourAllServiceModel => _oneMourAllServiceModel;
  bool get isLoading => _isLoading;
  String? get error => _error;

  // Setters for appointmentId and workerId
  void setAppointmentAndWorkerId(String appointmentId, String workerId) {
    _appointmentId = appointmentId;
    _workerId = workerId;
    notifyListeners();
  }

  Future<void> fetchAllCompletedAppointments() async {
    final Uri url = Uri.parse(
      ApiEndpoints.all_appointment_job_compeleted,
    ).replace(queryParameters: {'status': 'completedbyLemur'});

    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final String? accessToken = await _tokenStorage.getToken();

      if (accessToken == null) {
        _error = 'No access token found';
        _isLoading = false;
        notifyListeners();
        return;
      }

      final response = await http.get(
        url,
        headers: {
          'Authorization': 'Bearer $accessToken',
          'Content-Type': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        final jsonBody = json.decode(response.body);
        _appointmentData = AllCompleteAppointmentModel.fromJson(jsonBody);
        debugPrint("The Complete job list response ${response.body}");
        _error = null;
      } else {
        _error = 'Failed to load data: ${response.statusCode}';
      }
    } catch (e) {
      _error = 'An error occurred: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> getOneMowerAllServices() async {
    final url = Uri.parse(ApiEndpoints.one_mower_all_services);
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final String? accessToken = await _tokenStorage.getToken();

      if (accessToken == null) {
        _error = 'No access token found';
        _isLoading = false;
        notifyListeners();
        return;
      }

      final response = await http.get(
        url,
        headers: {
          'Authorization': 'Bearer $accessToken',
          'Content-Type': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        final jsonBody = json.decode(response.body);
        _oneMourAllServiceModel = OneMourAllServiceModel.fromJson(jsonBody);
        debugPrint("One Mower All Services response: ${response.body}");
        _error = null;
      } else {
        _error = 'Failed to load services: ${response.statusCode}';
      }
    } catch (error) {
      _error = 'An error occurred: $error';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> mowerGiveReviewLemur({
    required String appointMentId,
    required String workerId,
    required double rating,
    required String reviewText,
  }) async {
    final url = Uri.parse(ApiEndpoints.mower_give_review_lemur(appointMentId, workerId));
    debugPrint("The url is ${url}   ");

    try {
      final accessToken = await _tokenStorage.getToken();
      debugPrint("The access token is $accessToken");

      if (accessToken == null) {
        _error = 'No access token found';
        notifyListeners();
        return;
      }

      final response = await http.post(
        url,
        headers: {
          'Authorization': 'Bearer $accessToken',
          'Content-Type': 'application/json',
        },
        body: jsonEncode({"rating": rating, "comment": reviewText}),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        debugPrint("Review submitted successfully.");
        debugPrint("Response: ${response.body}");
        _error = null;
      } else {
        _error = 'Failed to submit review: ${response.statusCode}';
        debugPrint("Failed to submit review. Status: ${response.statusCode}");
        debugPrint("Body: ${response.body}");
      }
    } catch (error) {
      _error = 'Error submitting review: $error';
      debugPrint("Error submitting review: $error");
    } finally {
      notifyListeners();
    }
  }

  void clearData() {
    _appointmentData = null;
    _oneMourAllServiceModel = null;
    _appointmentId = null;
    _workerId = null;
    _error = null;
    notifyListeners();
  }
}