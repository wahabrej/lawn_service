import 'dart:io';

import 'package:dio/dio.dart';
import 'package:lawn_lemur/cors/constants/api_endpoints.dart';

import '../../../../cors/services/api_services.dart';
import '../../../../cors/services/token_storage.dart';
import '../../../../cors/services/user_id_storage.dart';
import '../../../domain/entities/post_job/post_job_request.dart';
import '../../../domain/repositories/post_job/post_job_repository.dart';

class PostJobRepositoryImpl implements PostJobRepository {
  final ApiService apiService;
  final TokenStorage tokenStorage;
  final UserIdStorage userIdStorage;

  PostJobRepositoryImpl({
    required this.apiService,
    required this.tokenStorage,
    required this.userIdStorage,
  });

  @override
  Future<Response> createPostJob(PostJobRequest request) async {
    final token = await tokenStorage.getToken();
    final userId = await userIdStorage.getUserId();

    if (token == null || userId == null) {
      throw Exception("User is not authenticated.");
    }

    final path = "${ApiEndpoints.create_job_post}$userId";


    // Handle the image file correctly
    MultipartFile? imageFile;
    if (request.lawncoverphoto.isNotEmpty) {
      File file = File(request.lawncoverphoto);
      if (await file.exists()) {
        imageFile = await MultipartFile.fromFile(request.lawncoverphoto, filename: 'lawncoverphoto.jpg');
      } else {
        throw Exception("Image file not found at ${request.lawncoverphoto}");
      }
    }

    final formData = FormData.fromMap({
      'address': request.address,
      'description': request.description,
      'size': request.size,
      'price': request.price,
      'date': request.date.toIso8601String(),
      'lawncoverphoto': imageFile ?? '',
    });

    final options = Options(
      headers: {
        'Authorization': 'Bearer $token',
      },
    );

    // Debugging: Log the full request URL and data
    print("Sending POST request to $path with data: ${formData.fields}");

    try {
      return await apiService.post(path, formData: formData, options: options);
    } catch (e) {
      print("Error: $e");
      rethrow;
    }
  }
}
