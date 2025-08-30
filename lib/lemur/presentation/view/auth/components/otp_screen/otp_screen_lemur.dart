import 'dart:async';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../../../../../cors/routes/route_names.dart';
import '../../../../../../cors/theme/app_colors.dart';
import '../../../../../../homeowner/presentation/viewmodels/auth/otp_verification_provider_home_owner.dart';
import '../../../widgets/primary_button.dart';
import 'widget/pincode_text_field.dart';

class OtpScreenLemur extends StatefulWidget {
  const OtpScreenLemur({super.key});

  @override
  State<OtpScreenLemur> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreenLemur> {
  String otp = '';
  bool isResendEnabled = false;
  int resendCountdown = 30;
  Timer? _timer;

  late TextEditingController emailController;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final args =
        ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
    emailController = args?['emailController'] as TextEditingController;
    startResendTimer();
  }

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

  void _onOtpCompleted(String value) {
    setState(() {
      otp = value;
    });
  }

  Future<void> _verifyOtp(BuildContext context) async {
    final provider = context.read<OtpVerificationProviderHomeOwner>();

    if (otp.isEmpty || otp.length < 4) {
      showDialog(
        context: context,
        builder:
            (context) => AlertDialog(
              title: const Text("Invalid OTP"),
              content: const Text("Please enter a valid OTP."),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text("Close"),
                ),
              ],
            ),
      );
      return;
    }

    await provider.verifyOtp(otp, emailController);

    if (provider.isOtpVerified && provider.user != null) {
      showDialog(
        context: context,
        builder:
            (context) => AlertDialog(
              title: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Image.asset(
                    'assets/icons/success.png',
                    height: 90,
                    errorBuilder:
                        (_, __, ___) =>
                            const Icon(Icons.check_circle, size: 90),
                  ),
                  SizedBox(height: 24.h),
                  Text(
                    "OTP verification successful!",
                    style: TextStyle(
                      color: AppColors.textPrimary,
                      fontWeight: FontWeight.w600,
                      fontSize: 16.sp,
                    ),
                  ),
                  SizedBox(height: 8.h),
                  Text(
                    "Your code has been successfully verified.",
                    style: TextStyle(
                      color: AppColors.textSecondary,
                      fontWeight: FontWeight.w400,
                      fontSize: 14.sp,
                    ),
                  ),
                  SizedBox(height: 16.h),
                  PrimaryButton(
                    text: "Next",
                    onPressed: () {
                      Navigator.pushNamed(
                        context,
                        RouteNames.equipmentVerification,
                      );
                    },
                  ),
                ],
              ),
            ),
      );
    } else if (provider.errorMessage != null) {
      showDialog(
        context: context,
        builder:
            (context) => AlertDialog(
              title: const Text("Error"),
              content: Text(provider.errorMessage!),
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
    final provider = context.watch<OtpVerificationProviderHomeOwner>();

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
              Center(
                child: Text(
                  "Code just sent to your email address",
                  style: TextStyle(
                    fontSize: 16.sp,
                    color: AppColors.textSecondary,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
              SizedBox(height: 65.h),
              provider.isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : PincodeTextField(onCompleted: _onOtpCompleted),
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
                          color:
                              isResendEnabled
                                  ? AppColors.link
                                  : AppColors.textSecondary,
                          fontWeight: FontWeight.w500,
                          fontSize: 18.sp,
                          decoration:
                              isResendEnabled ? TextDecoration.underline : null,
                        ),
                        recognizer:
                            TapGestureRecognizer()
                              ..onTap =
                                  isResendEnabled
                                      ? () => _resendOtp(context)
                                      : null,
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
                text: provider.isLoading ? "Verifying..." : "Verify",
                onPressed: () {
                  if (!provider.isLoading) _verifyOtp(context);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
