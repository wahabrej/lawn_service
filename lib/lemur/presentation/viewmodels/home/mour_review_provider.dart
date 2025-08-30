import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

import '../../../../cors/constants/api_endpoints.dart';
import '../../../../cors/services/token_storage.dart';
import '../../model/mour_review.dart';
import '../../model/mower_detail_model.dart';

class MourReviewProvider extends ChangeNotifier {

  MourReviewProvider(){
    //getMowerDetail();
  }
  List<Reviews> _reviews = [];
  bool _isLoading = false;

  final TokenStorage _tokenStorage = TokenStorage();

  List<Reviews> get reviews => _reviews;
  bool get isLoading => _isLoading;

  Future<void> getMourReview(String mourId) async {
    _isLoading = true;
    notifyListeners();

    try {
      final token = await _tokenStorage.getToken();
      final url = Uri.parse(ApiEndpoints.one_mour_all_review(mourId));

      debugPrint("Review API URL: $url");

      final response = await http.get(
        url,
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
      );

      debugPrint("API status code: ${response.statusCode}");
      debugPrint("API body: ${response.body}");

      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);
        final reviewModel = MourReviewModel.fromJson(jsonData);
        _reviews = reviewModel.reviews ?? [];
        debugPrint("Total reviews fetched: ${_reviews.length}");
      } else {
        _reviews = [];
        debugPrint(" Failed to fetch reviews: ${response.statusCode}");
      }
    } catch (e) {
      _reviews = [];
      debugPrint(" Exception during review fetch: $e");
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  MowerDetailModel? _mowerDetailModel;
  MowerDetailModel? get mowerDetailModel => _mowerDetailModel;

  Future<void> getMowerDetail(String? mowerId) async {
    final url = Uri.parse(ApiEndpoints.getMowerDetail(mowerId));

    try {
      final token = await _tokenStorage.getToken();
      final response = await http.get(
        url,
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
      );

      if (response.statusCode == 200 || response.statusCode == 201) {

        final jsonData = json.decode(response.body);
         _mowerDetailModel = MowerDetailModel.fromJson(jsonData);
         debugPrint("The Mower data is ${_mowerDetailModel?.data?.name}");
        debugPrint("The user data fetched successfully");




        debugPrint("The user data fetched successfully");
        notifyListeners();
      }
    } catch (error) {
      debugPrint("The error message is $error");

      notifyListeners();
    } finally {}
  }
}
