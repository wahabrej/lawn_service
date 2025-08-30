import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:lawn_lemur/cors/services/token_storage.dart';
import 'package:lawn_lemur/cors/constants/api_endpoints.dart';
import 'package:lawn_lemur/homeowner/domain/entities/post_job/post_job_request.dart';
import 'package:path/path.dart' as path;

class PostJobProvider extends ChangeNotifier {
  File? _selectedImage;
  String _errorMessage = '';
  bool _isLoading = false;

  File? get selectedImage => _selectedImage;
  String get errorMessage => _errorMessage;
  bool get isLoading => _isLoading;

  void setSelectedImage(File? image) {
    _selectedImage = image;
    if (image != null) {
      print('Image stored in provider:');
      print('Image Path: ${image.path}');
      print('Image Name: ${path.basename(image.path)}');
      print('File exists: ${image.existsSync()}');
    } else {
      print('No image stored in provider.');
    }
    notifyListeners();
  }

  Future<void> createPostJob(PostJobRequest request) async {
    _isLoading = true;
    _errorMessage = '';
    notifyListeners();

    print('Creating job post with request: ${request.toJson()}');

    final tokenStorage = TokenStorage();
    final token = await tokenStorage.getToken();

    if (token == null || token.isEmpty) {
      _errorMessage = 'No authentication token found. Please log in.';
      _isLoading = false;
      notifyListeners();
      print(_errorMessage);
      return;
    }

    final url = Uri.parse(ApiEndpoints.createJobPost);

    try {
      var multipartRequest = http.MultipartRequest('POST', url)
        ..headers['Authorization'] = 'Bearer $token'
        ..headers['Content-Type'] = 'multipart/form-data'
        ..fields['address'] = request.address
        ..fields['description'] = request.description
        ..fields['size'] = request.size
        ..fields['price'] = request.price.toString()
        ..fields['date'] = request.date.toIso8601String()
        ..fields['userId'] = request.userId;

      if (request.lawncoverphoto.isNotEmpty) {
        final imageFile = File(request.lawncoverphoto);
        if (imageFile.existsSync()) {
          print('Uploading image:');
          print('Image Path: ${request.lawncoverphoto}');
          print('Image Name: ${path.basename(request.lawncoverphoto)}');
          print('File size: ${await imageFile.length()} bytes');
          multipartRequest.files.add(
            await http.MultipartFile.fromPath(
              'lawncoverphoto', // Ensure this matches backend field name
              request.lawncoverphoto,
              filename: path.basename(request.lawncoverphoto),
            ),
          );
        } else {
          print('Image file does not exist at path: ${request.lawncoverphoto}');
          _errorMessage = 'Selected image file is not accessible.';
        }
      } else {
        print('No image provided for upload.');
      }

      final streamedResponse = await multipartRequest.send();
      final response = await http.Response.fromStream(streamedResponse);

      print('Response Status: ${response.statusCode}');
      print('Response Body: ${response.body}');

      if (response.statusCode == 201 || response.statusCode == 200) {
        _errorMessage = '';
        print('Job post created successfully');
        _selectedImage = null;
        notifyListeners();
      } else {
        String errorMsg = 'Failed to create job post: Status ${response.statusCode}';
        if (response.statusCode == 401) {
          errorMsg = 'Unauthorized: Please log in or check your credentials.';
          await tokenStorage.clearToken();
        } else if (response.statusCode == 400) {
          errorMsg = 'Invalid data provided.';
        } else if (response.statusCode == 500) {
          errorMsg = 'Server error. Please try again later.';
        }
        try {
          final errorData = jsonDecode(response.body);
          errorMsg += '\nDetails: ${errorData['message'] ?? 'No details provided'}';
        } catch (_) {
          // Non-JSON response
        }
        _errorMessage = errorMsg;
      }
    } catch (e) {
      _errorMessage = 'Error creating job post: $e';
      print(_errorMessage);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void clearError() {
    _errorMessage = '';
    notifyListeners();
  }
}