import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lawn_lemur/lemur/presentation/viewmodels/forgot_password_lemur/forgot_password_lemur_provider.dart';
import 'package:provider/provider.dart';
import '../../../../../../../../cors/routes/route_names.dart';
import '../../../../../../../../cors/theme/app_colors.dart';
import '../../../../../widgets/custom_text_field.dart';
import '../../../../../widgets/primary_button.dart';

class VerifyOtpScreen extends StatelessWidget {
  const VerifyOtpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    TextEditingController emailController = TextEditingController();

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              GestureDetector(
                onTap: () {
                  Navigator.pop(context);
                },
                child: Icon(Icons.arrow_back),
              ),
              SizedBox(height: 24.h),
              Center(
                child: Text(
                  "Forgot Password",
                  style: TextStyle(
                    fontSize: 28.sp,
                    color: AppColors.textPrimary,
                    fontWeight: FontWeight.w600,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              SizedBox(height: 10.h),
              Center(
                child: Text(
                  "Enter your email and we'll send you a mail to\n create a new password",
                  style: TextStyle(
                    fontSize: 16.sp,
                    color: AppColors.textSecondary,
                    fontWeight: FontWeight.w400,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              SizedBox(height: 32.h),
              Text("Email", style: _labelStyle()),
              SizedBox(height: 10.h),
              CustomTextField(
                hintText: 'Type your email',
                controller: emailController,
              ),
              SizedBox(height: 68.h),
              Consumer<ForgotPasswordLemurProvider>(
                builder: (context, provider, child) {
                  return Column(
                    children: [
                      if (provider.isLoading)
                        CircularProgressIndicator()
                      else if (provider.errorMessage != null)
                        Text(
                          "server error",
                          style: TextStyle(color: Colors.red),
                        ),
                      PrimaryButton(
                        text: 'Send OTP',
                        onPressed: () {
                          String email = emailController.text.trim();
                          if (email.isEmpty) {
                            provider.errorMessage = "Please enter your email.";
                            provider.notifyListeners();
                            return;
                          }
                          provider.requestForgotPasswordOtp(email);

                          Navigator.pushNamed(
                            context,
                            RouteNames.forgotPasswordOtpScreen,
                          );
                        },
                      ),
                    ],
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  TextStyle _labelStyle() => TextStyle(
    color: AppColors.textPrimary,
    fontSize: 16.sp,
    fontWeight: FontWeight.w500,
  );
}
