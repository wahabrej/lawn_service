import 'package:flutter/material.dart';
import '../../../../cors/services/local_storage.dart';
import '../../../domain/entities/auth/register/register_response.dart';
import '../../../domain/usecases/auth/register_usecase.dart';

class RegisterProvider extends ChangeNotifier {
  final RegisterUseCase _registerUseCase;
  final sessionIDStorage _sessionStorage = sessionIDStorage(); // Create an instance of sessionIDStorage

  RegisterProvider(this._registerUseCase);

  bool _isLoading = false;
  String? _error;
  RegisterResponse? _response;

  bool get isLoading => _isLoading;
  String? get error => _error;
  RegisterResponse? get response => _response;

  Future<void> register({
    required String name,
    required String email,
    required String password,
    required String role,
  }) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final result = await _registerUseCase(
        name: name,
        email: email,
        password: password,
        role: role,
      );
      _response = result;

      debugPrint("response result ${_response?.sessionID}");

      // Save session ID (token) to SharedPreferences after successful registration
      if (_response?.sessionID != null) {
        await _sessionStorage.saveID(_response!.sessionID!);
        debugPrint("Session ID saved: ${_response!.sessionID}");
      }
    } catch (e) {
      _error = e.toString();
      debugPrint("Error: $e");
    }

    _isLoading = false;
    notifyListeners();
  }
}
