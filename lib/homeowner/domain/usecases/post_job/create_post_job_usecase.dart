import 'package:dio/dio.dart';

import '../../entities/post_job/post_job_request.dart';
import '../../repositories/post_job/post_job_repository.dart';

class CreatePostJobUseCase {
  final PostJobRepository repository;

  CreatePostJobUseCase(this.repository);

  Future<Response> call(PostJobRequest request) {
    return repository.createPostJob(request);
  }
}
