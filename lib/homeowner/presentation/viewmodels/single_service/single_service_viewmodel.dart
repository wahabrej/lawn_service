import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:lawn_lemur/cors/constants/api_endpoints.dart';
import 'package:lawn_lemur/cors/services/token_storage.dart';
import '../../../domain/entities/single_service/service_entity.dart';
import '../../../domain/usecases/single_service/get_service_by_id.dart';
import '../../model/single_service_all_review_model.dart';

class SingleServiceViewModel extends ChangeNotifier {
  final TokenStorage _tokenStorage = TokenStorage();
  final GetServiceById getServiceById;
  String? _jobId;
  SingleServiceEntity? _service;
  SingleServiceAllReviewModel? _reviews;
  bool _isLoadingReviews = false;
  String? _errorMessage;

  String? get jobId => _jobId;
  SingleServiceEntity? get service => _service;
  SingleServiceAllReviewModel? get reviews => _reviews;
  bool get isLoadingReviews => _isLoadingReviews;
  String? get errorMessage => _errorMessage;

  SingleServiceViewModel(this.getServiceById);

  void setJobId(String id) {
    if (id.isEmpty) {
      _errorMessage = "Job ID cannot be empty";
      print(_errorMessage);
      notifyListeners();
      return;
    }
    // Reset reviews when setting a new job ID to prevent stale data
    if (_jobId != id) {
      _jobId = id;
      _reviews = null; // Clear previous reviews
      _isLoadingReviews = false;
      print('Job ID set: $_jobId');
      _fetchService();
    }
  }

  Future<void> _fetchService() async {
    if (_jobId == null) {
      _errorMessage = 'Job ID is null, exiting fetch';
      print(_errorMessage);
      notifyListeners();
      return;
    }

    try {
      print('Fetching service for Job ID: $_jobId');
      final service = await getServiceById.execute(_jobId!);

      if (service != null) {
        _service = service;
        _errorMessage = null;
        print('Service fetched successfully: ${service.address}');
        notifyListeners();
      } else {
        _errorMessage = 'Service not found or failed to fetch';
        print(_errorMessage);
        notifyListeners();
      }
    } catch (e) {
      _errorMessage = 'Error fetching service: $e';
      print(_errorMessage);
      notifyListeners();
    }
  }

  Future<void> getOneServiceAllReview(String serviceId) async {
    debugPrint("The service Id for the review is $serviceId");
    if (serviceId.isEmpty) {
      _errorMessage = 'Service ID is empty, exiting review fetch';
      print(_errorMessage);
      notifyListeners();
      return;
    }

    _isLoadingReviews = true;
    _errorMessage = null;
    notifyListeners();

    final url = Uri.parse(ApiEndpoints.single_service_all_review(serviceId));

    try {
      final accessToken = await _tokenStorage.getToken();
      final response = await http
          .get(
            url,
            headers: {
              'Authorization': 'Bearer $accessToken',
              'Content-Type': 'application/json',
            },
          )
          .timeout(const Duration(seconds: 30));

      if (response.statusCode == 200 || response.statusCode == 201) {
        final jsonData = jsonDecode(response.body);
        _reviews = SingleServiceAllReviewModel.fromJson(jsonData);
        print('Reviews fetched successfully: ${_reviews?.totalReview} reviews');

        notifyListeners();
      } else {
        _errorMessage = 'Failed to load reviews: ${response.statusCode}';
        print(_errorMessage);
        _reviews = null;
      }
    } catch (error) {
      _errorMessage = 'Error fetching reviews: $error';
      print(_errorMessage);
      _reviews = null;
    } finally {
      _isLoadingReviews = false;
      notifyListeners();
    }
  }
}
