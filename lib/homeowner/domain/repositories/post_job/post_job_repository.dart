import 'package:dio/dio.dart';

import '../../entities/post_job/post_job_request.dart';

abstract class PostJobRepository {
  Future<Response> createPostJob(PostJobRequest request);
}
