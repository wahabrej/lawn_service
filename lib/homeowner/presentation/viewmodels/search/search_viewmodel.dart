import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:lawn_lemur/cors/constants/api_endpoints.dart';
import '../../../../cors/services/token_storage.dart';
import '../../../data/model/search_response/location_response.dart';
import '../../../data/model/search_response/search_result_response.dart';

class SearchViewModel extends ChangeNotifier {
  final TextEditingController _searchController = TextEditingController();
  List<String> _suggestedLocations = [];
  List<Data> _searchResults = [];
  bool _isLoadingSuggestions = false;
  bool _isLoadingResults = false;
  String? _errorMessage;
  Timer? _debounceTimer;
  bool _isProgrammaticTextChange = false;
  bool _hasSearched = false;

  TextEditingController get searchController => _searchController;
  List<String> get suggestedLocations => _suggestedLocations;
  List<Data> get searchResults => _searchResults;
  bool get isLoadingSuggestions => _isLoadingSuggestions;
  bool get isLoadingResults => _isLoadingResults;
  String? get errorMessage => _errorMessage;
  bool get hasSearched => _hasSearched;

  SearchViewModel() {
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

      final url = Uri.parse('${ApiEndpoints.baseUrl}/api/services/suggestworker?q=$query');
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
          _suggestedLocations = jsonResponse
              .map((item) => LocationResponse.fromJson(item).location ?? '')
              .where((location) => location.isNotEmpty)
              .toList();
        } else if (jsonResponse is Map && jsonResponse.containsKey('data')) {
          _suggestedLocations = (jsonResponse['data'] as List)
              .map((item) => LocationResponse.fromJson(item).location ?? '')
              .where((location) => location.isNotEmpty)
              .toList();
        } else {
          _suggestedLocations = [];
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

  Future<void> searchWorkersByLocation(String address) async {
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

      final url = Uri.parse('${ApiEndpoints.baseUrl}/api/services/search-worker?address=$address');
      final response = await http.get(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        final jsonResponse = jsonDecode(response.body);
        final searchResultResponse = SearchResultResponse.fromJson(jsonResponse);
        _searchResults = searchResultResponse.data ?? [];
        _hasSearched = true;
      } else {
        _errorMessage = 'Failed to search workers: ${response.statusCode}';
      }
    } catch (e) {
      _errorMessage = 'Error searching workers: $e';
    } finally {
      _isLoadingResults = false;
      notifyListeners();
    }
  }

  Future<void> setTextAndSearch(String location) async {
    _isProgrammaticTextChange = true;
    _searchController.text = location;
    notifyListeners();

    await searchWorkersByLocation(location);

    _suggestedLocations = [];
    _isProgrammaticTextChange = false;
    notifyListeners();
  }

  void clearSearch() {
    _searchController.clear();
    _suggestedLocations = [];
    _searchResults = [];
    _errorMessage = null;
    _hasSearched = false;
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
