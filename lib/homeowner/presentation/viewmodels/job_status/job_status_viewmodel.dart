import 'package:flutter/cupertino.dart';
import 'package:dio/dio.dart';
import 'package:lawn_lemur/cors/constants/api_endpoints.dart';
import '../../../../cors/services/token_storage.dart';
import '../../../data/model/job_status/job_status_response.dart' show JobStatusResponse, Services;
import '../../../data/model/job_status/toggole_active_status_response.dart';

class JobStatusViewModel extends ChangeNotifier {
  List<Services> _services = [];
  bool _isLoading = false;
  final Map<String, bool> _togglingJobs = {};

  bool get isLoading => _isLoading;
  List<Services> get services => _services;
  ScrollController scrollController = ScrollController();
  int currentPage = 1;
  int totalPages = 1;

  JobStatusViewModel() {
    scrollController.addListener(_scrollListener);
    _fetchJobStatus();
  }

  bool isToggling(String jobId) => _togglingJobs[jobId] ?? false;

  Future<void> _fetchJobStatus() async {
    if (currentPage > totalPages) return;
    _setLoading(true);
    final token = await TokenStorage().getToken();
    final response = await _makeApiCall(token, currentPage);
    if (response != null) {
      _services.addAll(response.services ?? []);
      totalPages = response.pagination?.totalPages ?? 1;
      currentPage++;
    }
    _setLoading(false);
    notifyListeners();
  }

  Future<bool> toggleJobStatus(String serviceId, bool currentStatus) async {
    _togglingJobs[serviceId] = true;
    notifyListeners();

    final token = await TokenStorage().getToken();
    final response = await _makeToggleApiCall(token, serviceId);

    if (response != null && response.service != null) {
      final index = _services.indexWhere((service) => service.sId == serviceId);
      if (index != -1) {
        _services[index] = Services(
          sId: _services[index].sId,
          address: _services[index].address,
          description: _services[index].description,
          size: _services[index].size,
          price: _services[index].price,
          date: _services[index].date,
          lawncoverphoto: _services[index].lawncoverphoto,
          userId: _services[index].userId,
          active: response.service!.active,
          jobrequests: _services[index].jobrequests,
          createdAt: _services[index].createdAt,
          updatedAt: _services[index].updatedAt,
          iV: _services[index].iV,
        );
        _togglingJobs.remove(serviceId);
        notifyListeners();
        return true;
      }
    }

    _togglingJobs.remove(serviceId);
    notifyListeners();
    return false;
  }

  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  void _scrollListener() {
    if (scrollController.position.pixels == scrollController.position.maxScrollExtent) {
      _fetchJobStatus();
    }
  }

  Future<JobStatusResponse?> _makeApiCall(String? token, int page) async {
    try {
      final dio = Dio();
      final response = await dio.get(
        '${ApiEndpoints.baseUrl}/api/services/one-user-all-services',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
        queryParameters: {
          'page': page,
        },
      );
      if (response.statusCode == 200) {
        return JobStatusResponse.fromJson(response.data);
      }
    } catch (e) {
      print('Error fetching job status: $e');
    }
    return null;
  }

  Future<ToggoleActiveStatusResponse?> _makeToggleApiCall(String? token, String serviceId) async {
    try {
      final dio = Dio();
      final response = await dio.patch(
        '${ApiEndpoints.baseUrl}/api/services/make-active-or-inactive-service/$serviceId',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
      );
      if (response.statusCode == 200) {
        return ToggoleActiveStatusResponse.fromJson(response.data);
      }
    } catch (e) {
      print('Error toggling job status: $e');
    }
    return null;
  }

  @override
  void dispose() {
    scrollController.dispose();
    super.dispose();
  }
}