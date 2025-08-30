import 'package:dio/dio.dart';
import 'package:lawn_lemur/cors/constants/api_endpoints.dart';

import '../../../../../cors/services/api_services.dart';
import '../../../model/auth/register/register_response_model.dart';

abstract class RegisterRemoteDataSource {
  Future<RegisterResponseModel> register({
    required String name,
    required String email,
    required String password,
    required String role,
  });
}

class RegisterRemoteDataSourceImpl implements RegisterRemoteDataSource {
  final ApiService apiService;

  RegisterRemoteDataSourceImpl(this.apiService);

  @override
  Future<RegisterResponseModel> register({
    required String name,
    required String email,
    required String password,
    required String role,
  }) async {
    final response = await apiService.post(ApiEndpoints.register, data: {
      'name': name,
      'email': email,
      'password': password,
      'role': role,
    });

    return RegisterResponseModel.fromJson(response.data);
  }
}
