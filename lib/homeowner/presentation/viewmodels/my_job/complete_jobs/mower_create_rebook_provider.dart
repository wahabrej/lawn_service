import 'package:flutter/cupertino.dart';
import 'package:http/http.dart' as http;
import '../../../../../cors/constants/api_endpoints.dart';
import '../../../../../cors/services/token_storage.dart';

class MowerCreateRebookProvider extends ChangeNotifier {
  final TokenStorage _tokenStorage = TokenStorage();
  bool _isLoading = false;
  String? _errorMessage;

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<void> mowerRebookRequest(String serviceId, String workerId) async {
    if (serviceId.isEmpty || workerId.isEmpty) {
      _errorMessage = 'Service ID or Worker ID cannot be empty';
      notifyListeners();
      return;
    }

    final url = Uri.parse(
      ApiEndpoints.mower_create_rebook_request(serviceId, workerId),
    );

    try {
      final String? accessToken = await _tokenStorage.getToken();

      debugPrint("Worker Id Sertvice ID and Token $workerId $serviceId $accessToken");
      if (accessToken == null || accessToken.isEmpty) {
        throw Exception('No authentication token found. Please log in.');
      }

      _isLoading = true;
      _errorMessage = null; // Reset error message
      notifyListeners();

      final response = await http.post(
        url,
        headers: {
          'Authorization': 'Bearer $accessToken',
          'Content-Type': 'application/json',
        },
      );

      if (response.statusCode == 201) {
        print("Accept request successful: ${response.body}");

        debugPrint("Appointment create success: ${response.body}");
      } else {
        _errorMessage =
            'Failed to accept request: ${response.statusCode} - ${response.body}';
        print(
          'Request failed with status: ${response.statusCode} - ${response.body}',
        );
      }
    } catch (e) {
      _errorMessage = 'Error accepting request: $e';
      print('Error: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
