import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as path;
import '../../../../cors/constants/api_endpoints.dart';
import '../../../../cors/services/user_id_storage.dart';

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
    final XFile? pickedFile = await _picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      avatar = File(pickedFile.path);
      notifyListeners();
    }
  }

  Future<void> pickLawnPhoto() async {
    final XFile? pickedFile = await _picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      lawnPhoto = File(pickedFile.path);
      notifyListeners();
    }
  }

  Future<void> lemurProfileSetup() async {
    _isLoading = true;
    notifyListeners();
    final userStorage = UserIdStorage();
    final userId = await userStorage.getUserId();


    try {
      final dio = Dio();
      final formData = FormData.fromMap({
        if (avatar != null) 'avatar': await MultipartFile.fromFile(avatar!.path, filename: path.basename(avatar!.path)),
        if (zip != null) 'zip': zip,
        if (_address.isNotEmpty) 'address': _address,
        if (apparment != null) 'apparment': apparment,
        if (_city.isNotEmpty) 'city': _city,
        if (_state.isNotEmpty) 'state': _state,
        if (bio != null) 'bio': bio,
      });

      print('Request URL: ${ApiEndpoints.set_lemur_profile}');
      print('Form Data: $formData');
      final response = await dio.post(ApiEndpoints.set_lemur_profile(userId), data: formData);

      if (response.statusCode == 200) {
        print("Profile data uploaded successfully");
        _errorMessage = null;
      } else {
        _errorMessage = "Failed: ${response.statusCode} - ${response.data}";
        print(_errorMessage);
      }
    } catch (e) {
      if (e is DioException && e.response?.statusCode == 404) {
        _errorMessage = "Server could not find the endpoint. Please check the URL or contact support.";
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