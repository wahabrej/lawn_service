
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../../../../../../../cors/routes/route_names.dart';
import '../../../../../../../../cors/theme/app_colors.dart';
import '../../../../../../../../homeowner/presentation/viewmodels/auth/otp_verification_provider.dart';
import '../../../../../widgets/primary_button.dart';
import '../../../otp_screen/widget/pincode_text_field.dart'; // Import the PincodeTextField


class ConfirmOtpScreen extends StatefulWidget {
  const ConfirmOtpScreen({super.key});

  @override
  State<ConfirmOtpScreen> createState() => _ConfirmOtpScreenState();
}

class _ConfirmOtpScreenState extends State<ConfirmOtpScreen> {
  String otp = ''; // To store the entered OTP

  // This function will be called once OTP is completed
  void _onOtpCompleted(String value) {
    setState(() {
      otp = value; // Update OTP value when completed
    });
  }

  Future<void> _verifyOtp(BuildContext context) async {
    final provider = context.read<OtpVerificationProvider>();

    // Verify the OTP with the provider
    await provider.verifyOtp(otp);

    if (provider.user != null) {
      // OTP successfully verified
      Navigator.pushNamed(context, RouteNames.resetPasswordScreen); // Navigate to reset password screen
    } else if (provider.errorMessage != null) {
      // If verification failed, show error message
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text("Error"),
          content: Text("server error"),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Close"),
            ),
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<OtpVerificationProvider>();

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 24.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Back Icon
              GestureDetector(
                onTap: () => Navigator.pop(context),
                child: const Icon(Icons.arrow_back, size: 28),
              ),
              SizedBox(height: 32.h),

              // Title
              Center(
                child: Text(
                  "Confirm OTP",
                  style: TextStyle(
                    fontSize: 24.sp,
                    color: AppColors.textPrimary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              SizedBox(height: 8.h),

              // Subtitle
              Center(
                child: Text(
                  "Code just sent to your email address",
                  style: TextStyle(
                    fontSize: 16.sp,
                    color: AppColors.textSecondary,
                    fontWeight: FontWeight.w400,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              SizedBox(height: 65.h),

              // OTP input field
              PincodeTextField(onCompleted: _onOtpCompleted), // Pass OTP completed callback

              // Resend Prompt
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
                          color: AppColors.link,
                          fontWeight: FontWeight.w500,
                          fontSize: 18.sp,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 8.h),

              Center(
                child: Text(
                  "You can resend code in 30s",
                  style: TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),

              Spacer(),

              // Verify Button
              PrimaryButton(
                text: provider.isLoading ? "Verifying..." : "Verify",
                onPressed: provider.isLoading
                    ? () {} // Empty callback when loading (disabled)
                    : () => _verifyOtp(context), // Call verification when not loading
              ),
            ],
          ),
        ),
      ),
    );
  }
}

