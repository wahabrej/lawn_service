import 'dart:convert';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';
import 'package:lawn_lemur/cors/services/token_storage.dart';
import 'package:lawn_lemur/cors/services/user_id_storage.dart';
import 'package:mime/mime.dart';
import 'package:path/path.dart' as path;
import '../../../../cors/constants/api_endpoints.dart';

class MultiStepProvider with ChangeNotifier {
  int _currentStep = 0;
  File? _profilePhoto;
  String _address = '';
  String _aptSuite = '';
  String _city = '';
  String _state = '';
  String _postalCode = '';
  String _cardNumber = '';
  String _expiryDate = '';
  String _cvv = '';

  int get currentStep => _currentStep;
  File? get profilePhoto => _profilePhoto;
  String get address => _address;
  String get aptSuite => _aptSuite;
  String get city => _city;
  String get state => _state;
  String get postalCode => _postalCode;
  String get cardNumber => _cardNumber;
  String get expiryDate => _expiryDate;
  String get cvv => _cvv;

  void setCurrentStep(int step) {
    _currentStep = step;
    notifyListeners();
  }

  void setProfilePhoto(File? photo) {
    _profilePhoto = photo;
    if (photo != null) {
      print('Profile photo stored: ${photo.path}');
    } else {
      print('No profile photo stored.');
    }
    notifyListeners();
  }

  void setAddress(String value) {
    _address = value;
    notifyListeners();
  }

  void setAptSuite(String value) {
    _aptSuite = value;
    notifyListeners();
  }

  void setCity(String value) {
    _city = value;
    notifyListeners();
  }

  void setState(String value) {
    _state = value;
    notifyListeners();
  }

  void setPostalCode(String value) {
    _postalCode = value;
    notifyListeners();
  }

  void setCardNumber(String value) {
    _cardNumber = value;
    notifyListeners();
  }

  void setExpiryDate(String value) {
    _expiryDate = value;
    notifyListeners();
  }

  void setCvv(String value) {
    _cvv = value;
    notifyListeners();
  }

  bool validateStep(int step) {
    switch (step) {
      case 0:
        return true; // Profile photo is optional
      case 1:
        return true; // Address fields are optional
      case 2:
        return true; // Card details are optional
      default:
        return false;
    }
  }

  File? avatar;
  File? lawnPhoto;
  bool _isLoading = false;
  String? _errorMessage;

  String? zip;
  String? apparment;
  String? bio;

  final ImagePicker _picker = ImagePicker();

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<void> pickAvatar() async {
    final XFile? pickedFile = await _picker.pickImage(
      source: ImageSource.gallery,
    );
    if (pickedFile != null) {
      avatar = File(pickedFile.path);
      notifyListeners();
    }
  }

  Future<void> pickLawnPhoto() async {
    final XFile? pickedFile = await _picker.pickImage(
      source: ImageSource.gallery,
    );
    if (pickedFile != null) {
      lawnPhoto = File(pickedFile.path);
      notifyListeners();
    }
  }

  Future<void> lemurProfileSetup() async {
    final tokenStorage = TokenStorage();
    final token = await tokenStorage.getToken();
    final userIdStorage = UserIdStorage();
    final userId = await userIdStorage.getUserId();

    if (userId == null) {
      _errorMessage = "No user ID available. Please log in or register.";
      print(_errorMessage);
      _isLoading = false;
      notifyListeners();
      return;
    }
    if (token == null) {
      _errorMessage = "No authentication token available. Please log in.";
      print(_errorMessage);
      _isLoading = false;
      notifyListeners();
      return;
    }

    debugPrint('User ID set profile: $userId');
    debugPrint('User Token set profile: $token');
    debugPrint('User zip set profile: $zip');
    debugPrint('User address set profile: $_address');
    debugPrint('User appartment set profile: $apparment');
    debugPrint('User city set profile: $_city');
    debugPrint('User state set profile: $_state');
    debugPrint('User bio set profile: $bio');
    debugPrint('Avatar path: ${avatar?.path}');

    _isLoading = true;
    notifyListeners();

    try {
      final url = Uri.parse(ApiEndpoints.set_lemur_profile(userId));
      http.Response response;

      if (avatar != null) {
        debugPrint("Sending multipart PUT request with avatar...");

        final request = http.MultipartRequest('PUT', url);
        request.headers['Authorization'] = 'Bearer $token';

        // Add form fields
        if (zip != null) request.fields['zip'] = zip!;
        if (_address.isNotEmpty) request.fields['address'] = _address;
        if (apparment != null) request.fields['apparment'] = apparment!;
        if (_city.isNotEmpty) request.fields['city'] = _city;
        if (_state.isNotEmpty) request.fields['state'] = _state;
        if (bio != null) request.fields['bio'] = bio!;

        // Add avatar image
        String? mimeType = lookupMimeType(avatar!.path);
        String filename = path.basename(avatar!.path);

        request.files.add(
          await http.MultipartFile.fromPath(
            'avatar',
            avatar!.path,
            filename: filename,
            contentType: mimeType != null ? DioMediaType.parse(mimeType) : null,
          ),
        );

        final streamedResponse = await request.send();
        response = await http.Response.fromStream(streamedResponse);
      } else {
        debugPrint("Sending JSON PUT request (no avatar)...");

        response = await http.put(
          url,
          headers: {
            'Authorization': 'Bearer $token',
            'Content-Type': 'application/json',
          },
          body: jsonEncode({
            if (zip != null) 'zip': zip,
            if (_address.isNotEmpty) 'address': _address,
            if (apparment != null) 'apparment': apparment,
            if (_city.isNotEmpty) 'city': _city,
            if (_state.isNotEmpty) 'state': _state,
            if (bio != null) 'bio': bio,
          }),
        );
      }

      if (response.statusCode >= 200 && response.statusCode < 300) {
        print("Profile data uploaded successfully: ${response.body}");
        _errorMessage = null;
      } else {
        _errorMessage = "Failed: ${response.statusCode} - ${response.body}";
        print(_errorMessage);
      }
    } catch (e) {
      if (e is http.ClientException) {
        _errorMessage = "Network error: $e";
      } else {
        _errorMessage = "Upload error: $e";
      }
      print(_errorMessage);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
