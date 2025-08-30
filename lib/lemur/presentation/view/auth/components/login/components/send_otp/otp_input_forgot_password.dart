import 'dart:async';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../../../../../../../cors/routes/route_names.dart';
import '../../../../../../../../cors/theme/app_colors.dart';
import '../../../../../../../../lemur/presentation/view/auth/components/otp_screen/widget/pincode_text_field.dart';
import '../../../../../../viewmodels/forgot_password_lemur/reset_password_lemur_provider.dart';
import '../../../../../widgets/primary_button.dart';

class OtpInputForgotPassword extends StatefulWidget {
  const OtpInputForgotPassword({super.key});

  @override
  State<OtpInputForgotPassword> createState() => _OtpInputForgotPasswordState();
}

class _OtpInputForgotPasswordState extends State<OtpInputForgotPassword> {
  bool isResendEnabled = false;
  int resendCountdown = 30;
  Timer? _timer;

  String otp = '';

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    startResendTimer();
  }

  // Start the resend countdown timer
  void startResendTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (resendCountdown == 0) {
        setState(() {
          isResendEnabled = true;
        });
        timer.cancel();
      } else {
        setState(() {
          resendCountdown--;
        });
      }
    });
  }

  // This method is called when the OTP is completed
  void _onOtpCompleted(String value) {
    setState(() {
      otp = value;
    });
    // Store the OTP in the provider
    final provider = context.read<ResetPasswordLemurProvider>();
    provider.updateOtp(otp);
  }

  // When "Next" is clicked, navigate to the ResetPasswordScreen
  void _navigateToResetPasswordScreen(BuildContext context) {
    // You can navigate to the ResetPasswordScreen with the OTP passed as an argument
    Navigator.pushNamed(
      context,
      RouteNames.resetPasswordScreen, // Define your ResetPasswordScreen route name
    );
  }

  void _resendOtp(BuildContext context) {
    setState(() {
      isResendEnabled = false;
      resendCountdown = 30;
    });
    startResendTimer();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 24.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              GestureDetector(
                onTap: () => Navigator.pop(context),
                child: const Icon(Icons.arrow_back, size: 28),
              ),
              SizedBox(height: 32.h),
              Center(
                child: Text("Confirm OTP",
                    style: TextStyle(
                      fontSize: 24.sp,
                      color: AppColors.textPrimary,
                      fontWeight: FontWeight.w600,
                    )),
              ),
              SizedBox(height: 8.h),
              Center(
                child: Text("Code just sent to your email address",
                    style: TextStyle(
                      fontSize: 16.sp,
                      color: AppColors.textSecondary,
                      fontWeight: FontWeight.w400,
                    )),
              ),
              SizedBox(height: 65.h),
              PincodeTextField(onCompleted: _onOtpCompleted),
              SizedBox(height: 110.h),
              Center(
                child: RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: "Didn’t get the OTP? ",
                        style: TextStyle(
                          color: AppColors.textPrimary,
                          fontWeight: FontWeight.w400,
                          fontSize: 18.sp,
                        ),
                      ),
                      TextSpan(
                        text: "Resend",
                        style: TextStyle(
                          color: isResendEnabled ? AppColors.link : AppColors.textSecondary,
                          fontWeight: FontWeight.w500,
                          fontSize: 18.sp,
                          decoration: isResendEnabled ? TextDecoration.underline : null,
                        ),
                        recognizer: TapGestureRecognizer()
                          ..onTap = isResendEnabled ? () => _resendOtp(context) : null,
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 8.h),
              Center(
                child: Text(
                  isResendEnabled
                      ? "You can resend now"
                      : "You can resend in $resendCountdown seconds",
                  style: TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
              const Spacer(),
              PrimaryButton(
                text: "Next", // Changed button text to "Next"
                onPressed: () {
                  _navigateToResetPasswordScreen(context); // Navigate when clicked
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
