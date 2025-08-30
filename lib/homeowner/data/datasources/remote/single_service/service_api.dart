import 'package:flutter/widgets.dart';

import '../../../../../cors/services/api_services.dart';

class ServiceApi {
  final ApiService _apiService = ApiService();

  Future<Map<String, dynamic>> fetchServiceById(String id) async {
    try {
      final response = await _apiService.get('/api/services/get-one-service/$id');
      debugPrint("API RESPONSE: ${response.data}");
      return response.data;

    } catch (e) {
      rethrow;
    }
  }
}
