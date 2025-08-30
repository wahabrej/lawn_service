import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:lawn_lemur/cors/services/token_storage.dart';
import 'dart:convert';
import '../../../../../cors/constants/api_endpoints.dart';
import '../../../model/lemur_all_pending_rebook_model.dart';

class LemurPendingAllRebookRequestProvider extends ChangeNotifier {
  LemurAllPendingRebookModel? _rebookData;
  bool _isLoading = false;
  String? _errorMessage;

  LemurAllPendingRebookModel? get rebookData => _rebookData;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  final TokenStorage _tokenStorage = TokenStorage();

  Future<void> lemurPendingAllRebookRequest() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final String? accessToken = await _tokenStorage.getToken();
      final url = Uri.parse(ApiEndpoints.lemur_all_rebook_list);
      final response = await http.get(
        url,
        headers: {
          'Authorization': 'Bearer $accessToken',
          'Content-Type': 'application/json',
        },
      );

      if (response.statusCode == 201) {
        final jsonData = jsonDecode(response.body);
        _rebookData = LemurAllPendingRebookModel.fromJson(jsonData);

        // PRINT DEBUG START
        debugPrint("Rebook API Success. Message: ${_rebookData?.message}");
        if (_rebookData?.service != null && _rebookData!.service!.isNotEmpty) {
          for (var s in _rebookData!.service!) {
            debugPrint(
              "➡Rebook Request - ID: ${s.sId}, UserID: ${s.userId}, Price: ${s.price}",
            );
          }
        } else {
          debugPrint("ℹNo rebook services found.");
        }
        // PRINT DEBUG END
      } else {
        _errorMessage = 'Failed to load data: ${response.statusCode}';
      }
    } catch (e) {
      _errorMessage = 'Error: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  //          lemur_rebook_accept_request

  Future<void> lemurRebookAcceptRequest(String rebookId) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final String? accessToken = await _tokenStorage.getToken();

      debugPrint("========The rebookId is: $rebookId");
      final Uri url = Uri.parse(
        ApiEndpoints.lemur_rebook_accept_request(rebookId),
      ).replace(queryParameters: {'status': 'confirmed'});

      final response = await http.post(
        url,
        headers: {
          'Authorization': 'Bearer $accessToken',
          'Content-Type': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        debugPrint("Rebook accepted: ${data['message'] ?? 'Success'}");

        // Optional refresh
        await lemurPendingAllRebookRequest();
      } else {
        _errorMessage =
            'Failed: ${response.statusCode} ${response.reasonPhrase}';
        debugPrint(_errorMessage);
      }
    } catch (e) {
      _errorMessage = 'Exception: $e';
      debugPrint(_errorMessage);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
