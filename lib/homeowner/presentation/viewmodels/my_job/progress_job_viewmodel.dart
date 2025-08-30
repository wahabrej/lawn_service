import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:lawn_lemur/homeowner/presentation/viewmodels/refund/refund_request_provider.dart';
import 'dart:convert';

import '../../../../cors/constants/api_endpoints.dart';
import '../../../../cors/services/token_storage.dart';
import '../../../data/model/my_jobs/progress_job_response.dart';

class ProgressJobProvider extends ChangeNotifier {
  final TokenStorage _tokenStorage = TokenStorage();

  ProgressJobResponse? _progressData;
  ProgressJobResponse? get progressData => _progressData;

  String? _error;
  String? get error => _error;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _jobId;
  String? get jobId => _jobId;

  String? _beforeImageUrl;
  String? get beforeImageUrl => _beforeImageUrl;

  String? _afterImageUrl;
  String? get afterImageUrl => _afterImageUrl;


  // Set the jobId and process image URLs
  void setJobId(String id) {
    _jobId = id;
    debugPrint("In provider setJobId: $id");
    _updateImageUrls();
    notifyListeners();
  }

  // Process progress data to extract before and after image URLs
  void _updateImageUrls() {
    if (_progressData != null && _jobId != null) {
      final jobProgress = _progressData!.data?.firstWhere(
            (data) => data.sId == _jobId,
        orElse: () => Data(),
      );

      if (jobProgress != null &&
          jobProgress.progress != null &&
          jobProgress.progress!.isNotEmpty) {
        _beforeImageUrl = '';
        _afterImageUrl = '';

        for (var progress in jobProgress.progress!) {
          if (progress.stage != null) {
            if (progress.stage == "started-job" && progress.image != null) {
              _beforeImageUrl =
              '${ApiEndpoints.baseUrl}/uploads/images/${progress.image}';
              debugPrint("beforeImageUrl: $_beforeImageUrl");
            }

            debugPrint("stage: ${progress.image}");

            if (progress.stage == "job-completed" && progress.image != null) {
              _afterImageUrl =
              '${ApiEndpoints.baseUrl}/uploads/images/${progress.image}';
              debugPrint("afterImageUrl: $_afterImageUrl");
            }
          }
        }
      }
    }
  }

  Future<void> fetchProgressJobs(String status) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final token = await _tokenStorage.getToken();
      debugPrint("Fetching progress jobs with token: $token");

      final response = await http.get(
        Uri.parse(
          "${ApiEndpoints.baseUrl}/api/appointment/all-progress-appointment",
        ).replace(queryParameters: {"status": status}),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
      );

      debugPrint("Response Status: ${response.statusCode}");
      debugPrint("Response Body: ${response.body}");

      if (response.statusCode == 200) {
        final decoded = json.decode(response.body);
        _progressData = ProgressJobResponse.fromJson(decoded);
        debugPrint(
          "Parsed ProgressJobResponse: ${_progressData?.data?.length} jobs loaded",
        );
        _updateImageUrls(); // Update image URLs after fetching new data
      } else {
        _error =
        'Failed to fetch progress jobs. Status: ${response.statusCode}';
        debugPrint(_error);
      }
    } catch (e) {
      _error = 'Error: $e';
      debugPrint(_error);
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<void> homeOwnerJobCompleteAccept(String appointmentId) async {
    final url = Uri.parse(
      ApiEndpoints.homeowner_job_complete_accept(appointmentId),
    );

    debugPrint("The url with appointment Id $url");
    try {
      final accessToken = await _tokenStorage.getToken();

      if (accessToken == null || accessToken.isEmpty) {
        throw Exception('No authentication token found. Please log in.');
      }

      final response = await http.patch(
        url,
        headers: {
          'Authorization': 'Bearer $accessToken',
          'Content-Type': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        debugPrint('Job completed successfully');
      } else {
        debugPrint('Failed to accept job completion: ${response.statusCode}');
      }
    } catch (error) {
      debugPrint('Error: $error');
      throw Exception('Error completing the job: $error');
    }
  }
}