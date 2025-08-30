import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class ProfilePhotoViewModel extends ChangeNotifier {
  String? _imagePath;
  final ImagePicker _picker = ImagePicker();

  String? get imagePath => _imagePath;

  Future<void> uploadPhoto() async {
    try {
      final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
      if (image != null) {
        _imagePath = image.path;
        notifyListeners();
      }
    } catch (e) {
      debugPrint("Image pick error: $e");
    }
  }
}
