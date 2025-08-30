import 'package:flutter/cupertino.dart';

class LemureSignupScreenProvider extends ChangeNotifier {
  bool _isvisible = false;

  bool get isvisible => _isvisible;

  void togglePasswordVisibility() {
    _isvisible = !_isvisible;
    notifyListeners(); // This is important to notify listeners!
  }
}
