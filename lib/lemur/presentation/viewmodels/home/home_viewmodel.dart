import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:lawn_lemur/cors/constants/api_endpoints.dart';
import 'package:lawn_lemur/cors/services/token_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../model/all_jobs_model.dart';
import '../../model/all_promocode_model.dart';
import '../../model/lemur_all_review_model.dart';
import '../../model/one_service_detail_model.dart';

class HomeProviderLemur extends ChangeNotifier {
  AllJobsModel? _allJobs;
  AllPromoCodeModel? _allPromoCodeModel;
  bool _isLoading = false;
  bool _isPromoLoading = false;
  String? _errorMessage;
  int? _lastResponseStatus;
  final TokenStorage _tokenStorage = TokenStorage();
  List<String> _appliedPostIds = [];
  OneServiceDetailsModel? _service;
  String? _jobId;
  bool _isLoadingReviews = false;
  LemurAllReviewModel? _reviews;
  // Map to track loading state for each job request
  final Map<String, bool> _jobRequestLoading = {};
  // Store success message for display on refresh
  String? _successMessage;

  AllJobsModel? get allJobs => _allJobs;
  AllPromoCodeModel? get allPromoCodeModel => _allPromoCodeModel;
  bool get isLoading => _isLoading;
  bool get isPromoLoading => _isPromoLoading;
  String? get errorMessage => _errorMessage;
  int? get lastResponseStatus => _lastResponseStatus;
  List<String> get appliedPostIds => _appliedPostIds;
  OneServiceDetailsModel? get service => _service;
  LemurAllReviewModel? get reviews => _reviews;
  bool get isLoadingReviews => _isLoadingReviews;
  String? get successMessage => _successMessage;

  bool _isPaginationLoading = false;
  int _currentPage = 1;
  int? _totalPages;
  int? get totalPages => _totalPages;

  bool get isPaginationLoading => _isPaginationLoading;
  int get currentPage => _currentPage;

  HomeProviderLemur() {
    _loadAppliedPosts();
    getAllJobs();
    getPromoCode();
  }

  Future<void> _loadAppliedPosts() async {
    final prefs = await SharedPreferences.getInstance();
    _appliedPostIds = prefs.getStringList('appliedPostIds') ?? [];
    notifyListeners();
  }

  Future<void> _saveAppliedPosts() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList('appliedPostIds', _appliedPostIds);
  }

  bool hasApplied(String postId) {
    return _appliedPostIds.contains(postId);
  }

  bool isJobRequestLoading(String jobId) {
    return _jobRequestLoading[jobId] ?? false;
  }

  void clearSuccessMessage() {
    _successMessage = null;
    notifyListeners();
  }

  Future<void> getAllJobs({int page = 1, int limit = 10}) async {
    if (isPaginationLoading ||
        (_allJobs?.pagination?.totalPages != null &&
            page > _allJobs!.pagination!.totalPages!)) {
      debugPrint(
        "Skipping fetch: isPaginationLoading: $isPaginationLoading, page: $page",
      );
      return;
    }

    _isPaginationLoading = true;
    notifyListeners();

    final url = Uri.parse(ApiEndpoints.get_all_job).replace(
      queryParameters: {'page': page.toString(), 'limit': limit.toString()},
    );

    try {
      final String? accessToken = await _tokenStorage.getToken();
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

      debugPrint("Response Body: ${response.body}");

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        debugPrint("Full API response: $data");
        debugPrint("Pagination data: ${data['pagination']}");

        _allJobs ??= AllJobsModel.fromJson(data);
        if (page == 1) {
          _allJobs!.services =
              (data['services'] as List<dynamic>)
                  .map((x) => Services.fromJson(x))
                  .toList();
        } else {
          _allJobs!.services!.addAll(
            (data['services'] as List<dynamic>)
                .map((x) => Services.fromJson(x))
                .toList(),
          );
        }

        _currentPage = page;
        debugPrint(
          "Updated currentPage: $_currentPage, totalPages: ${_allJobs?.pagination?.totalPages}",
        );
      } else {
        throw Exception('Failed to load services: ${response.statusCode}');
      }
    } catch (error) {
      _errorMessage = error.toString();
      debugPrint("Error fetching jobs: $error");
    } finally {
      _isPaginationLoading = false;
      notifyListeners();
    }
  }

  void setJobId(String id) {
    if (id.isEmpty) {
      _errorMessage = "Job ID cannot be empty";
      debugPrint(_errorMessage);
      notifyListeners();
      return;
    }
    if (_jobId != id) {
      _jobId = id;
      _reviews = null;
      _service = null;
      _isLoadingReviews = false;
      debugPrint('Job ID set: $_jobId');
      _fetchService();
    }
  }

  Future<void> _fetchService() async {
    if (_jobId == null) {
      _errorMessage = 'Job ID is null, exiting fetch';
      debugPrint(_errorMessage);
      notifyListeners();
      return;
    }

    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    final url = Uri.parse(ApiEndpoints.get_one_service(_jobId!));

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

  Future<void> getOneServiceAllReviewLemur(String serviceId) async {
    debugPrint("The service Id for the review is $serviceId");
    if (serviceId.isEmpty) {
      _errorMessage = 'Service ID is empty, exiting review fetch';
      debugPrint(_errorMessage);
      notifyListeners();
      return;
    }

    _isLoadingReviews = true;
    _errorMessage = null;
    notifyListeners();

    final url = Uri.parse(ApiEndpoints.single_service_all_review(serviceId));

    try {
      final accessToken = await _tokenStorage.getToken();
      debugPrint('Access Token for Reviews: $accessToken');

      if (accessToken == null || accessToken.isEmpty) {
        throw Exception('No authentication token found. Please log in.');
      }

      final response = await http
          .get(
        url,
        headers: {
          'Authorization': 'Bearer $accessToken',
          'Content-Type': 'application/json',
        },
      )
          .timeout(const Duration(seconds: 30));

      debugPrint('Reviews Response Status: ${response.statusCode}');
      debugPrint('Reviews Response Body: ${response.body}');

      if (response.statusCode == 200) {
        final jsonData = jsonDecode(response.body);
        _reviews = LemurAllReviewModel.fromJson(jsonData);
        debugPrint(
          'Reviews fetched successfully: ${_reviews?.totalReview} reviews',
        );
      } else {
        String errorMsg = 'Failed to load reviews: ${response.statusCode}';
        if (response.statusCode == 401) {
          errorMsg = 'Unauthorized: Please log in or check your credentials.';
          await _tokenStorage.clearToken();
        } else if (response.statusCode == 404) {
          errorMsg = 'Reviews not found. Please try again later.';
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
    } catch (error) {
      debugPrint('Error fetching reviews: $error');
      _errorMessage = error.toString().replaceFirst('Exception: ', '');
      _reviews = null;
    } finally {
      _isLoadingReviews = false;
      notifyListeners();
    }
  }

  String? _error;
  String? get error => _error;

  Future<void> getPromoCode() async {
    _isPromoLoading = true;
    _error = null;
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
        debugPrint(
          'Parsed Promo Codes Count: ${_allPromoCodeModel?.promocodes?.length ?? 0}',
        );
      } else {
        String errorMsg =
            'Failed to load promo codes: Status ${response.statusCode}';
        if (response.statusCode == 401) {
          errorMsg = 'Unauthorized: Please log in or check your credentials.';
          await _tokenStorage.clearToken();
        } else if (response.statusCode == 404) {
          errorMsg = 'Promo codes not found. Please try again later.';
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
    } catch (error) {
      debugPrint('Error fetching promo codes: $error');
      _error = error.toString().replaceFirst('Exception: ', '');
    } finally {
      _isPromoLoading = false;
      notifyListeners();
    }
  }

  Future<void> requestJob(String serviceId) async {
    if (hasApplied(serviceId)) {
      _errorMessage = 'You have already applied for this job.';
      _lastResponseStatus = 409;
      notifyListeners();
      return;
    }

    debugPrint("Requesting job with ID: $serviceId");
    final url = Uri.parse(ApiEndpoints.request_for_job(serviceId));

    try {
      final String? accessToken = await _tokenStorage.getToken();
      debugPrint('Access Token: $accessToken');

      if (accessToken == null || accessToken.isEmpty) {
        throw Exception('No authentication token found. Please log in.');
      }

      // Set loading state for this specific job
      _jobRequestLoading[serviceId] = true;
      _errorMessage = null;
      _lastResponseStatus = null;
      _successMessage = null;
      notifyListeners();

      final response = await http.post(
        url,
        headers: {
          'Authorization': 'Bearer $accessToken',
          'Content-Type': 'application/json',
        },
      );

      debugPrint('Request Job Response Status: ${response.statusCode}');
      debugPrint('Request Job Response Body: ${response.body}');

      _lastResponseStatus = response.statusCode;
      if (response.statusCode == 200 || response.statusCode == 201) {
        debugPrint("Request successful: ${response.body}");
        _appliedPostIds.add(serviceId);
        await _saveAppliedPosts();
        _successMessage = 'Application submitted successfully!';
      } else {
        String errorMsg =
            'Failed to request job: Status ${response.statusCode}';
        if (response.statusCode == 401) {
          errorMsg = 'Unauthorized: Please log in or check your credentials.';
          await _tokenStorage.clearToken();
        } else if (response.statusCode == 404) {
          errorMsg = 'Job not found. Please try again later.';
        } else if (response.statusCode == 500) {
          errorMsg = 'Server error. Please try again later.';
        }
        try {
          final errorData = json.decode(response.body);
          errorMsg +=
          '\nDetails: ${errorData['message'] ?? 'No details provided'}';
        } catch (_) {
        }
        throw Exception(errorMsg);
      }
    } catch (e) {
      debugPrint('Error requesting job: $e');
      _errorMessage = e.toString().replaceFirst('Exception: ', '');
      _lastResponseStatus = null;
    } finally {
      // Clear loading state for this specific job
      _jobRequestLoading.remove(serviceId);
      notifyListeners();
    }
  }
}