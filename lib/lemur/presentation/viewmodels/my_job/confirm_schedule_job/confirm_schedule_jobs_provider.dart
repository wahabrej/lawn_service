import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart' as parser;
import 'package:lawn_lemur/cors/constants/api_endpoints.dart';
import 'package:lawn_lemur/cors/services/token_storage.dart';

// Aliased imports to avoid naming conflicts
import 'package:lawn_lemur/homeowner/presentation/model/single_appointment_data_model.dart'
as single;
import '../../../model/confirm_appointment_model.dart' as confirm;

import 'package:mime/mime.dart';

class ConfirmScheduleJobsProvider extends ChangeNotifier {
  List<confirm.Appointments> _confirmedAppointments = [];
  bool _isLoading = false;
  String? _error;
  final TokenStorage _tokenStorage = TokenStorage();
  String? _appointmentId;
  String? _workerId;
  single.SingleApppointmentDataModel? _singleAppointment;

  List<confirm.Appointments> get confirmedAppointments =>
      _confirmedAppointments;
  bool get isLoading => _isLoading;
  String? get error => _error;
  single.SingleApppointmentDataModel? get singleAppointment =>
      _singleAppointment;
  String? get appointmentId => _appointmentId;
  String? get workerId => _workerId;

  String? get beforeImageUrl => _singleAppointment?.data?.beforeImageUrl;
  String? get afterImageUrl => _singleAppointment?.data?.afterImageUrl;

  File? _beforeImage;
  File? _afterImage;


  File? get beforeImage => _beforeImage;
  set setBeforeImage(File beforeImage) {
    _beforeImage = beforeImage;
    notifyListeners();
  }

  File? get afterImage => _afterImage;
  set setAfterImage(File afterImage) {
    _afterImage = afterImage;
    notifyListeners();
  }

  void setAppointmentIdAndWorkerId(String appointmentId, String workerId) {
    _appointmentId = appointmentId;
    _workerId = workerId;
    notifyListeners();
  }

  Future<void> fetchConfirmedAppointments(String status) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    final Uri url = Uri.parse(ApiEndpoints.all_confirm_appointment_lemur)
        .replace(queryParameters: {'status': status});

    try {
      final String? accessToken = await _tokenStorage.getToken();

      final response = await http.get(
        url,
        headers: {
          'Authorization': 'Bearer $accessToken',
          'Content-Type': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        final model = confirm.ConfirmAppointmentModel.fromJson(data);
        _confirmedAppointments = model.appointments ?? [];
        debugPrint(
            "Fetched ${_confirmedAppointments.length} confirmed appointments");
      } else {
        _error = "Failed: ${response.statusCode}";
        debugPrint("API error: ${response.body}");
      }
    } catch (e) {
      _error = "Exception: $e";
      debugPrint(_error);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> confirm_jobs_single_data(String appointmentId) async {
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      final foundAppointment = _confirmedAppointments.firstWhere(
            (appointment) => appointment.sId == appointmentId,
        orElse: () => throw Exception("Appointment not found"),
      );

      _singleAppointment = single.SingleApppointmentDataModel(
        success: true,
        message: "Fetched from local list",
        data: single.Data(
          sId: foundAppointment.sId,
          userId: foundAppointment.userId,
          workerId: foundAppointment.workerId != null
              ? single.WorkerId(sId: foundAppointment.workerId)
              : null,
          appointmentDate: foundAppointment.appointmentDate,
          status: foundAppointment.status,
          price: foundAppointment.price?.toDouble(),
          notes: foundAppointment.notes,
          createdAt: foundAppointment.createdAt,
          updatedAt: foundAppointment.updatedAt,
          iV: foundAppointment.iV,
          serviceId: foundAppointment.serviceId != null
              ? single.ServiceId(sId: foundAppointment.serviceId?.sId)
              : null,
        ),
      );

      debugPrint(
          "Single appointment converted locally: ${_singleAppointment?.data?.sId}");
    } catch (e) {
      _error = "Error fetching local appointment: $e";
      debugPrint(_error);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> updateAppointmentStage(
      String appointmentId,
      String stage, [
        File? image,
      ]) async {
    final String? token = await _tokenStorage.getToken();
    final Uri url = Uri.parse(ApiEndpoints.lemur_current_stage(appointmentId));

    debugPrint(
        "Updating stage: $stage for appointment ID: $appointmentId with image path: ${image?.path}");

    try {
      http.Response response;

      if (image != null) {
        debugPrint("Sending multipart PATCH request with image...");
        final request = http.MultipartRequest('PATCH', url);
        if (token != null && token.isNotEmpty) {
          request.headers['Authorization'] = 'Bearer $token';
        } else {
          debugPrint("Warning: No authentication token found.");
        }

        request.fields['stage'] = stage;

        String? mimeType = lookupMimeType(image.path);
        String filename = image.path.split('/').last;

        request.files.add(
          await http.MultipartFile.fromPath(
            'lawnphoto',
            image.path,
            filename: filename,
            contentType:
            mimeType != null ? parser.MediaType.parse(mimeType) : null,
          ),
        );

        final streamedResponse = await request.send();
        response = await http.Response.fromStream(streamedResponse);
      } else {
        debugPrint("Sending JSON PATCH request (no image)...");
        response = await http.patch(
          url,
          headers: {
            if (token != null && token.isNotEmpty)
              'Authorization': 'Bearer $token',
            'Content-Type': 'application/json',
          },
          body: jsonEncode({'stage': stage}),
        );
      }

      if (response.statusCode >= 200 && response.statusCode < 300) {
        debugPrint(
            "Stage updated successfully: ${response.statusCode} - ${response.body}");
        final responseData = jsonDecode(response.body);
        if (responseData['data'] != null) {
          _singleAppointment =
              single.SingleApppointmentDataModel.fromJson(responseData);
          final index = _confirmedAppointments.indexWhere(
                  (app) => app.sId == appointmentId);
          if (index != -1) {
            _confirmedAppointments[index] =
                confirm.Appointments.fromJson(responseData['data']);
          }
          notifyListeners();
        }
      } else {
        debugPrint(
            "Failed to update stage: ${response.statusCode} - ${response.body}");
        _error = "Failed to update stage: ${response.statusCode}";
        notifyListeners();
      }
    } catch (e) {
      debugPrint("Exception during stage update: $e");
      _error = "Exception during stage update: $e";
      notifyListeners();
    }
  }

  void setBeforePhoto(File beforeImage) {
    _beforeImage = beforeImage;
    notifyListeners();
  }

  void setAfterPhoto(File afterImage) {
    _afterImage = afterImage;
    notifyListeners();
  }

  Future<void> lemur_give_review({
    required String appointmentIdlemur,
    required double rating,
    required String reviewText,
  }) async {
    debugPrint(
        "Appointment and worker Id for the review $appointmentIdlemur");
    final url =
    Uri.parse(ApiEndpoints.lemur_give_review(appointmentIdlemur));

    try {
      final accessToken = await _tokenStorage.getToken();
      debugPrint("The access token is $accessToken");

      final response = await http.post(
        url,
        headers: {
          if (accessToken != null && accessToken.isNotEmpty)
            'Authorization': 'Bearer $accessToken',
          'Content-Type': 'application/json',
        },
        body: jsonEncode({"rating": rating, "comment": reviewText}),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        debugPrint("Review submitted successfully.");
        debugPrint("Response: ${response.body}");
      } else {
        debugPrint(
            "Failed to submit review. Status: ${response.statusCode}");
        debugPrint("Body: ${response.body}");
        _error = "Failed to submit review: ${response.statusCode}";
        notifyListeners();
      }
    } catch (error) {
      debugPrint("Error submitting review: $error");
      _error = "Error submitting review: $error";
      notifyListeners();
    }
  }
}
