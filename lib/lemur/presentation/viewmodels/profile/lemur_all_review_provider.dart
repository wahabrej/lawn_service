import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:lawn_lemur/cors/services/token_storage.dart';
import '../../../../cors/constants/api_endpoints.dart';
import '../../model/lemur_all_review_model.dart';

class LemurAllReviewProvider extends ChangeNotifier {
  List<Reviews> _reviews = [];
  bool _isLoading = false;

  final TokenStorage _tokenStorage = TokenStorage();

  List<Reviews> get reviews => _reviews;
  bool get isLoading => _isLoading;

  Future<void> getAllReviewLemur(String workerId) async {
    _isLoading = true;
    notifyListeners();

    try {
      final token = await _tokenStorage.getToken();
      final url = Uri.parse(ApiEndpoints.get_all_review_lemur(workerId));
      debugPrint("Review API URL: $url");

      final response = await http.get(url,
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
      );
      debugPrint("API status code: ${response.statusCode}");
      debugPrint("API body: ${response.body}");

      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);
        final reviewModel = LemurAllReviewModel.fromJson(jsonData);
        _reviews = reviewModel.reviews ?? [];

        debugPrint("Total reviews fetched: ${_reviews.length}");
        for (var review in _reviews) {
          debugPrint("Rating: ${review.rating}, Comment: ${review.comment}");
        }
      } else {
        debugPrint("❌ Failed to fetch reviews: ${response.statusCode}");
        debugPrint("❌ Server message: ${response.body}");
      }
    } catch (e) {
      debugPrint("❌ Exception during review fetch: $e");
    }

    _isLoading = false;
    notifyListeners();
  }


}
