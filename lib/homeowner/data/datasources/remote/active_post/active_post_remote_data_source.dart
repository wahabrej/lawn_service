import 'package:dio/dio.dart';

import '../../../../../cors/services/api_services.dart';
import '../../../model/active_post/active_post_response_model.dart';

abstract class ActivePostRemoteDataSource {
  Future<ActivePostResponseModel> getAllActivePosts({int page, int limit});
}

class ActivePostRemoteDataSourceImpl implements ActivePostRemoteDataSource {
  final ApiService apiService;

  ActivePostRemoteDataSourceImpl(this.apiService);

  @override
  Future<ActivePostResponseModel> getAllActivePosts({int page = 1, int limit = 5}) async {
    final response = await apiService.get(
      '/api/services/get-all-service',
      queryParameters: {'page': page, 'limit': limit},
    );
    return ActivePostResponseModel.fromJson(response.data);
  }
}
