import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../../../../../cors/constants/api_endpoints.dart';
import '../../../../cors/services/token_storage.dart';
import '../../../data/model/search/search_job_response.dart';

class LemurSearchViewModel extends ChangeNotifier {
  final TextEditingController _searchController = TextEditingController();
  List<String> _suggestedLocations = [];
  List<SearchData> _searchResults = [];
  bool _isLoadingSuggestions = false;
  bool _isLoadingResults = false;
  String? _errorMessage;
  Timer? _debounceTimer;
  bool _isProgrammaticTextChange = false;

  TextEditingController get searchController => _searchController;
  List<String> get suggestedLocations => _suggestedLocations;
  List<SearchData> get searchResults => _searchResults;
  bool get isLoadingSuggestions => _isLoadingSuggestions;
  bool get isLoadingResults => _isLoadingResults;
  String? get errorMessage => _errorMessage;

  LemurSearchViewModel() {
    _searchController.addListener(_onSearchQueryChanged);
  }

  void _onSearchQueryChanged() {
    if (_isProgrammaticTextChange) return;

    _debounceTimer?.cancel();
    _debounceTimer = Timer(const Duration(milliseconds: 500), () {
      final query = _searchController.text.trim();
      if (query.isNotEmpty) {
        fetchSuggestedLocations(query);
      } else {
        _suggestedLocations = [];
        _errorMessage = null;
        notifyListeners();
      }
    });
  }

  Future<void> fetchSuggestedLocations(String query) async {
    _isLoadingSuggestions = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final token = await TokenStorage().getToken();
      if (token == null) {
        _errorMessage = 'Authentication token not found.';
        _isLoadingSuggestions = false;
        notifyListeners();
        return;
      }

      final url = Uri.parse('${ApiEndpoints.baseUrl}/api/services/suggest?q=$query');
      final response = await http.get(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        final jsonResponse = jsonDecode(response.body);

        if (jsonResponse is List) {
          // Handle the case where the response is a List of dynamic objects
          _suggestedLocations = (jsonResponse)
              .map<String>((item) => item['location'] ?? '')  // Explicitly map to String
              .where((location) => location.isNotEmpty)
              .toList();
        } else if (jsonResponse is Map && jsonResponse.containsKey('data')) {
          // Handle the case where the response is a Map with 'data' key
          final dataList = (jsonResponse['data'] as List)
              .map((item) => SearchData.fromJson(item))
              .toList();

          // Now extract the addresses from the data list
          _suggestedLocations = dataList
              .map<String>((data) => data.address ?? '')  // Explicitly map to String
              .where((location) => location.isNotEmpty)
              .toList();
        }

        _searchResults = [];
      } else {
        _errorMessage = 'Failed to load suggestions: ${response.statusCode}';
      }
    } catch (e) {
      _errorMessage = 'Error fetching suggestions: $e';
    } finally {
      _isLoadingSuggestions = false;
      notifyListeners();
    }
  }




  Future<void> searchServicesByLocation(String address) async {
    _isLoadingResults = true;
    _errorMessage = null;
    _suggestedLocations = [];
    notifyListeners();

    try {
      final token = await TokenStorage().getToken();
      if (token == null) {
        _errorMessage = 'Authentication token not found.';
        _isLoadingResults = false;
        notifyListeners();
        return;
      }

      final url = Uri.parse('${ApiEndpoints.baseUrl}/api/services/search?address=$address');
      final response = await http.get(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        final jsonResponse = jsonDecode(response.body);
        final searchJobResponse = SearchJobResponse.fromJson(jsonResponse);
        _searchResults = searchJobResponse.data ?? [];
      } else {
        _errorMessage = 'Failed to search services: ${response.statusCode}';
      }
    } catch (e) {
      _errorMessage = 'Error searching services: $e';
    } finally {
      _isLoadingResults = false;
      notifyListeners();
    }
  }

  Future<void> setTextAndSearch(String location) async {
    _isProgrammaticTextChange = true;
    _searchController.text = location;
    notifyListeners();

    await searchServicesByLocation(location);

    _suggestedLocations = [];
    _isProgrammaticTextChange = false;
    notifyListeners();
  }

  void clearSearch() {
    _searchController.clear();
    _suggestedLocations = [];
    _searchResults = [];
    _errorMessage = null;
    notifyListeners();
  }

  @override
  void dispose() {
    _searchController.removeListener(_onSearchQueryChanged);
    _searchController.dispose();
    _debounceTimer?.cancel();
    super.dispose();
  }
}
