import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';
import 'package:lawn_lemur/cors/services/user_id_storage.dart';
import 'package:mime/mime.dart';
import 'package:path/path.dart' as path;
import 'package:lawn_lemur/cors/constants/api_endpoints.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../cors/services/token_storage.dart';
import '../../../data/model/update_user/update_user_response_model.dart';

class ProfileViewmodel extends ChangeNotifier {
  final List<Map<String, dynamic>> _userInfo = [
    {
      'image': "assets/icons/profile.png",
      "title": "Personal information",
      "route": "/editProfileScreen",
    },
    {
      'image': "assets/icons/bank.png",
      "title": "Bank Info",
      "route": "/bankInfoScreen",
    },
    {
      'image': "assets/icons/invite.png",
      "title": "Invite a Friend",
      "route": "/inviteFriendScreen",
    },

    {
      'image': "assets/icons/earning.png",
      "title": "Withdraw",
      "route": "/earningScreen",
    },

    // {
    //   'image': "assets/icons/job_status.png",
    //   "title": "Job Status",
    //   "route": "/jobStatusScreen",
    // },
    {
      'image': "assets/icons/support.png",
      "title": "Customer Support",
      "route": "/customerSupportScreen",
    },
    {
      'image': "assets/icons/phone.png",
      "title": "About This App",
      "route": "/lemurAboutTheApp",
    },
  ];

  List<Map<String, dynamic>> get userInfo => _userInfo;

  bool _isLoading = false;
  String? _errorMessage;
  UpdateUserResponseModel? _userResponse;
  String? _userId;

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  UpdateUserResponseModel? get userResponse => _userResponse;

  Future<void> init() async {
    await _loadUserId();
  }

  Future<void> _loadUserId() async {
    _userId = await UserIdStorage().getUserId();
    debugPrint("UserId: ${_userId}");
    notifyListeners();
  }

  Future<void> updateProfile({
    String? name,
    String? address,
    String? password,
    String? zip,
    String? appartment,
    String? city,
    String? state,
    String? bio,
    File? avatarFile,
    File? lawnPhotoFile,
  }) async {
    if (_userId == null) {
      debugPrint('User ID is null, loading user ID');
      await _loadUserId(); // Ensure user ID is loaded
      if (_userId == null) {
        _errorMessage = 'User ID not found';
        notifyListeners();
        return;
      }
    }

    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final url = Uri.parse('${ApiEndpoints.baseUrl}/api/users/update-profile/$_userId');
      final token = await TokenStorage().getToken();

      final request = http.MultipartRequest('PUT', url);
      request.headers['Authorization'] = 'Bearer $token';

      if (name != null && name.isNotEmpty) request.fields['name'] = name;
      if (address != null && address.isNotEmpty) request.fields['address'] = address;
      if (password != null && password.isNotEmpty) request.fields['password'] = password;
      if (zip != null && zip.isNotEmpty) request.fields['zip'] = zip;
      if (appartment != null && appartment.isNotEmpty) request.fields['appartment'] = appartment;
      if (city != null && city.isNotEmpty) request.fields['city'] = city;
      if (state != null && state.isNotEmpty) request.fields['state'] = state;
      if (bio != null && bio.isNotEmpty) request.fields['bio'] = bio;

      if (avatarFile != null) {
        final avatarMime = lookupMimeType(avatarFile.path);
        request.files.add(
          await http.MultipartFile.fromPath(
            'avatar',
            avatarFile.path,
            contentType: avatarMime != null ? MediaType.parse(avatarMime) : null,
          ),
        );
      }

      if (lawnPhotoFile != null) {
        final lawnMime = lookupMimeType(lawnPhotoFile.path);
        request.files.add(
          await http.MultipartFile.fromPath(
            'lawnphoto',
            lawnPhotoFile.path,
            contentType: lawnMime != null ? MediaType.parse(lawnMime) : null,
          ),
        );
      }

      final response = await request.send();
      final responseBody = await response.stream.bytesToString();

      if (response.statusCode == 200) {
        final jsonData = json.decode(responseBody);
        _userResponse = UpdateUserResponseModel.fromJson(jsonData);
      } else {
        _errorMessage = 'Failed to update profile: ${response.statusCode} - ${response.reasonPhrase}';
      }
    } catch (e) {
      _errorMessage = 'An error occurred: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
