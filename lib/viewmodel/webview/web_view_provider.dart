import 'package:flutter/material.dart';

class WebViewProvider extends ChangeNotifier {
  String _url = 'https://example.com';
  String? _title;

  String get url => _url;
  String? get title => _title;

  void setWebViewData({required String url, String? title}) {
    _url = url;
    _title = title;
    notifyListeners();
  }
}