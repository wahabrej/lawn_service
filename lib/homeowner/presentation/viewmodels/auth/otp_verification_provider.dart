import 'package:flutter/material.dart';

import '../../../domain/entities/user/user.dart';
import '../../../domain/usecases/auth/verify_email_otp_usecase.dart';


class OtpVerificationProvider extends ChangeNotifier {
  final VerifyEmailOtpUseCase verifyEmailOtpUseCase;

  OtpVerificationProvider({required this.verifyEmailOtpUseCase});

  bool isLoading = false;
  String? errorMessage;
  User? user;
  String? token;

  Future<void> verifyOtp(String otp) async {
    try {

      debugPrint("==================success to otp================");
      isLoading = true;
      errorMessage = null;
      notifyListeners();

      final (User fetchedUser, String fetchedToken) = await verifyEmailOtpUseCase.call(otp);
      user = fetchedUser;
      token = fetchedToken;

      isLoading = false;
      notifyListeners();
    } catch (e) {
      debugPrint("==================failed to otp================");

      print("Error during OTP verification: $e");
      isLoading = false;
      errorMessage = "OTP verification failed. Please try again.";
      notifyListeners();
    }
  }
}
