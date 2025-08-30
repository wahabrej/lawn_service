import 'dart:convert';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:mime/mime.dart';
import 'package:http_parser/http_parser.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:lawn_lemur/cors/constants/api_endpoints.dart';
import '../../../data/model/refund/refund_request_response.dart';

class RefundRequestProvider with ChangeNotifier {
  String? _jobId;
  String? _reason;
  File? _file;

  String? get jobId => _jobId;
  String? get reason => _reason;

  void setJobId(String id) {
    debugPrint("Setting jobId: $id");
    _jobId = id;
    notifyListeners();
  }

  void setReason(String reason) {
    debugPrint("Setting reason: $reason");
    _reason = reason;
    notifyListeners();
  }

  void setFileBytes(Uint8List bytes, String name) {
    debugPrint("Warning: setFileBytes used but not applicable.");
  }

  void setFile(File file) {
    debugPrint("Selected image file: ${file.path}");
    _file = file;
    notifyListeners();
  }

  Future<RefundRequestResponse?> submitRefund() async {
    if (_jobId == null || _reason == null) {
      throw Exception('Job ID or reason is null');
    }

    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('token');
    if (token == null) throw Exception('Token not found');

    final uri = Uri.parse('${ApiEndpoints.baseUrl}/api/refund/make-refund/$_jobId');

    final request = http.MultipartRequest('POST', uri)
      ..headers['Authorization'] = 'Bearer $token'
      ..fields['reason'] = _reason!;

    if (_file != null) {
      final mimeType = lookupMimeType(_file!.path);
      final contentType = mimeType != null ? MediaType.parse(mimeType) : null;

      debugPrint("Attaching file: ${_file!.path}, MIME: $mimeType");

      request.files.add(
        await http.MultipartFile.fromPath(
          'refundphoto',
          _file!.path,
          contentType: contentType,
        ),
      );
    }

    final streamed = await request.send();
    final respString = await streamed.stream.bytesToString();

    debugPrint("Response Status: ${streamed.statusCode}");
    debugPrint("Response Body: $respString");

    if (streamed.statusCode == 200 || streamed.statusCode == 201) {
      final decoded = json.decode(respString);
      return RefundRequestResponse.fromJson(decoded);
    } else {
      throw Exception('Failed: $respString');
    }
  }
}
