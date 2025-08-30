import 'dart:convert';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:mime/mime.dart';
import 'package:path/path.dart' as path;
import 'package:lawn_lemur/cors/constants/api_endpoints.dart';
import 'package:lawn_lemur/cors/services/token_storage.dart';
import 'package:lawn_lemur/cors/services/user_id_storage.dart';
import '../../../domain/entities/post_job/post_job_request.dart';

class PostJobProvider with ChangeNotifier {
  bool _isLoading = false;
  String _errorMessage = '';
  String _successMessage = '';
  File? _selectedImage;
  final TokenStorage _tokenStorage = TokenStorage();
  final UserIdStorage _userIdStorage = UserIdStorage();

  bool get isLoading => _isLoading;
  String get errorMessage => _errorMessage;
  String get successMessage => _successMessage;
  File? get selectedImage => _selectedImage;

  Future<void> createPostJob(PostJobRequest request) async {
    _isLoading = true;
    _errorMessage = '';
    _successMessage = '';
    notifyListeners();

    final userId = await _userIdStorage.getUserId();
    if (userId == null) {
      _errorMessage = 'No user ID available. Please log in.';
      _isLoading = false;
      notifyListeners();
      return;
    }

    final accessToken = await _tokenStorage.getToken();
    if (accessToken == null) {
      _errorMessage = 'No authentication token available. Please log in.';
      _isLoading = false;
      notifyListeners();
      return;
    }

    final url = Uri.parse(ApiEndpoints.create_job_post(userId));

    try {
      http.Response response;

      if (_selectedImage != null) {
        debugPrint("Sending multipart POST request with image...");
        final multipartRequest = http.MultipartRequest('POST', url);
        multipartRequest.headers['Authorization'] = 'Bearer $accessToken';

        // Add form fields
        multipartRequest.fields['address'] = request.address;
        multipartRequest.fields['description'] = request.description;
        multipartRequest.fields['size'] = request.size;
        multipartRequest.fields['price'] = request.price.toString();
        multipartRequest.fields['date'] = request.date.toIso8601String();
        multipartRequest.fields['userId'] = request.userId;

        // Add image
        String? mimeType = lookupMimeType(_selectedImage!.path);
        String filename = path.basename(_selectedImage!.path);

        multipartRequest.files.add(
          await http.MultipartFile.fromPath(
            'lawncoverphoto', // Match the API field name
            _selectedImage!.path,
            filename: filename,
            contentType: mimeType != null ? DioMediaType.parse(mimeType) : null,          ),
        );

        final streamedResponse = await multipartRequest.send();
        response = await http.Response.fromStream(streamedResponse);
      } else {
        debugPrint("Sending JSON POST request (no image)...");
        response = await http.post(
          url,
          headers: {
            'Authorization': 'Bearer $accessToken',
            'Content-Type': 'application/json',
          },
          body: jsonEncode({
            'address': request.address,
            'description': request.description,
            'size': request.size,
            'price': request.price,
            'date': request.date.toIso8601String(),
           // 'userId': request.userId,
            'lawncoverphoto': request.lawncoverphoto,
          }),
        );
      }

      if (response.statusCode >= 200 && response.statusCode < 300) {
        debugPrint('Post job created successfully: ${response.body}');
        _successMessage = 'Post job created successfully!';
      } else {
        _errorMessage = 'Failed to create post job: ${response.statusCode} - ${response.body}';
        debugPrint(_errorMessage);
      }
    } catch (e) {
      _errorMessage = 'Failed to create post job: $e';
      debugPrint('Exception during post job creation: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void setSelectedImage(File? image) {
    _selectedImage = image;
    debugPrint("PostJobProvider: Image set to ${_selectedImage?.path}");
    notifyListeners();
  }
}