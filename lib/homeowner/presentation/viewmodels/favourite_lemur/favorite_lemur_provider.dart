import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:lawn_lemur/cors/constants/api_endpoints.dart';

import '../../../../cors/services/token_storage.dart';
import '../../../data/model/favourite_lemur/favourite_lemur_response_model.dart';

class FavoriteLemurProvider with ChangeNotifier {
  List<Favorites> favoriteLemurs = [];
  bool isLoading = false;
  bool hasFetched = false;

  // Fetch all favorite lemurs
  Future<void> fetchFavorites() async {
    if (hasFetched && !isLoading) return; // Prevent multiple fetches unless explicitly allowed
    isLoading = true;
    notifyListeners();

    try {
      final token = await TokenStorage().getToken();
      if (token == null) {
        debugPrint('No token found. Please log in.');
        isLoading = false;
        notifyListeners();
        return;
      }

      final response = await http.get(
        Uri.parse('${ApiEndpoints.baseUrl}/api/favorites/allfavorites'),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final favoriteLemurResponse = FavouriteLemurResponseModel.fromJson(data);
        favoriteLemurs = favoriteLemurResponse.favorites ?? [];
      } else {
        debugPrint('Failed to load favorites. Status code: ${response.statusCode}');
        debugPrint('Response body: ${response.body}');
      }
    } catch (e) {
      debugPrint('Error: $e');
    } finally {
      isLoading = false;
      hasFetched = true;
      notifyListeners();
    }
  }

  // Remove a favorite lemur
  Future<void> removeFavorite(String favoriteId) async {
    try {
      final token = await TokenStorage().getToken();
      if (token == null) {
        debugPrint('No token found. Please log in.');
        return;
      }

      final response = await http.delete(
        Uri.parse('${ApiEndpoints.baseUrl}/api/favorites/favorites/$favoriteId'),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        // Remove locally for immediate UI feedback
        favoriteLemurs.removeWhere((lemur) => lemur.sId == favoriteId);
        // Reset hasFetched to allow refetching
        hasFetched = false;
        // Refetch favorites to ensure consistency with server
        await fetchFavorites();
      } else {
        debugPrint('Failed to remove favorite. Status code: ${response.statusCode}');
        debugPrint('Response body: ${response.body}');
      }
    } catch (e) {
      debugPrint('Error: $e');
    }
  }
}