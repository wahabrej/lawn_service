import 'package:flutter/material.dart';
import '../../../data/model/auth/login/login_response_model.dart';
import '../../../domain/usecases/auth/login_usecase.dart';

enum LoginState { idle, loading, success, error }

class LoginProvider extends ChangeNotifier {
  final LoginUseCase loginUseCase;

  LoginProvider({required this.loginUseCase});

  LoginState _state = LoginState.idle;
  LoginState get state => _state;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  LoginResponseModel? _loginData;
  LoginResponseModel? get loginData => _loginData;

  Future<void> login(String email, String password) async {
    _state = LoginState.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      _loginData = await loginUseCase.execute(email, password);
      _state = LoginState.success;
    } catch (e) {
      _state = LoginState.error;
      _errorMessage = e.toString();
    }

    notifyListeners();
  }

  void reset() {
    _state = LoginState.idle;
    _errorMessage = null;
    _loginData = null;
    notifyListeners();
  }
}
