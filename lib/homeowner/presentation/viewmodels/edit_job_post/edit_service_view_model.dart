import 'dart:io';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';
import 'package:mime/mime.dart';
import '../../../../cors/services/token_storage.dart';

class EditServiceViewModel extends ChangeNotifier {
  final String baseUrl;
  final String jobId;

  String? address;
  String? jobDescription;
  String lawnSize = 'Not Sure';
  String? price;
  DateTime? date;
  File? photoFile;

  bool isLoading = false;
  String? message;

  EditServiceViewModel({required this.baseUrl, required this.jobId});

  void setAddress(String v) {
    address = v;
    notifyListeners();
  }

  void setJobDescription(String v) {
    jobDescription = v;
    notifyListeners();
  }

  void setLawnSize(String v) {
    lawnSize = v;
    notifyListeners();
  }

  void setPrice(String v) {
    price = v;
    notifyListeners();
  }

  void setDate(DateTime v) {
    date = v;
    notifyListeners();
  }

  void setPhoto(File f) {
    photoFile = f;
    notifyListeners();
  }

  Future<void> submit() async {
    isLoading = true;
    message = null;
    notifyListeners();

    final uri = Uri.parse('$baseUrl/api/services/update-service/$jobId');
    final request = http.MultipartRequest('POST', uri);

    if (address != null) request.fields['address'] = address!;
    if (jobDescription != null) request.fields['description'] = jobDescription!;
    if (lawnSize.isNotEmpty) request.fields['size'] = lawnSize;
    if (price != null) request.fields['price'] = price!;
    if (date != null) {
      request.fields['date'] =
      "${date!.year.toString().padLeft(4, '0')}-${date!.month.toString().padLeft(2, '0')}-${date!.day.toString().padLeft(2, '0')}";
    }

    final token = await TokenStorage().getToken();
    if (token != null) {
      request.headers['Authorization'] = 'Bearer $token';
    }

    if (photoFile != null) {
      final mimeType = lookupMimeType(photoFile!.path) ?? 'image/jpeg';
      request.files.add(
        await http.MultipartFile.fromPath(
          'lawncoverphoto',
          photoFile!.path,
          contentType: MediaType.parse(mimeType),
        ),
      );
    }

    try {
      final streamedResp = await request.send();
      final resp = await http.Response.fromStream(streamedResp);
      final jsonBody = json.decode(resp.body);

      if (resp.statusCode == 200) {
        message = jsonBody['message'] ?? 'Updated successfully';
      } else {
        message = jsonBody['message'] ?? 'Update failed: ${resp.statusCode}';
      }
    } catch (e) {
      message = 'Error: $e';
    }

    isLoading = false;
    notifyListeners();
  }
}
