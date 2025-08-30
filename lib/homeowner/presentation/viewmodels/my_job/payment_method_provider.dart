import 'package:flutter/material.dart';

class PaymentMethod {
  final String id;
  final String logoPath;
  final String cardNumber;
  final String expiry;

  PaymentMethod({
    required this.id,
    required this.logoPath,
    required this.cardNumber,
    required this.expiry,
  });
}

class PaymentMethodProvider with ChangeNotifier {
  String _selectedId;

  PaymentMethodProvider(this._selectedId);

  String get selectedId => _selectedId;

  void selectMethod(String id) {
    _selectedId = id;
    notifyListeners();
  }
}
