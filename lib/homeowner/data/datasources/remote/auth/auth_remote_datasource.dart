import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import '../../../../../cors/constants/api_endpoints.dart';
import '../../../../../cors/services/api_services.dart';
import '../../../model/auth/otp/otp_verification_response.dart';

class AuthRemoteDataSource {
  final ApiService apiService;

  AuthRemoteDataSource(this.apiService);

  Future<OtpVerificationResponse> verifyEmailOtp(String otp) async {
    try {
      final requestData = {'otp': otp};

      debugPrint('Sending OTP verification request to: ${ApiEndpoints.verifyEmailWithOtp}');
      debugPrint('Request Data: $requestData');

      final response = await apiService.post(
        ApiEndpoints.verifyEmailWithOtp,
        data: requestData,
      );

      debugPrint('OTP verification response: ${response.data}');
      return OtpVerificationResponse.fromJson(response.data);

    } on DioException catch (e) {
      if (e.response != null) {
        final statusCode = e.response?.statusCode;
        final message = e.response?.data['message'] ?? 'Unknown error';

        debugPrint('Error Response Status: $statusCode');
        debugPrint('Error Response Data: ${e.response?.data}');

        if (statusCode == 400) {
          throw Exception('OTP verification failed: $message');
        } else if (statusCode == 404) {
          throw Exception('OTP verification failed: Resource not found.');
        } else if (statusCode == 500) {
          throw Exception('Server encountered an error. Please try again later.');
        }
      } else {
        debugPrint('Dio Error: ${e.message}');
      }

      throw Exception('Failed to verify OTP: ${e.message}');
    } catch (e) {
      debugPrint('Unexpected Error: $e');
      throw Exception('Failed to verify OTP: $e');
    }
  }


}
