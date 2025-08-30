import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lawn_lemur/lemur/presentation/viewmodels/forgot_password_lemur/reset_password_lemur_provider.dart';
import 'package:provider/provider.dart';

import '../../../../../../../../cors/routes/route_names.dart';
import '../../../../../../../../cors/theme/app_colors.dart';
import '../../../../../widgets/custom_text_field.dart';
import '../../../../../widgets/primary_button.dart';

class ResetPasswordScreen extends StatelessWidget {
  ResetPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Define controllers for text fields to capture user input
    final TextEditingController emailController = TextEditingController();
    final TextEditingController passwordController = TextEditingController();
    final TextEditingController confirmPasswordController = TextEditingController();

    return Scaffold(
      backgroundColor: const Color(0xffFFFFFF),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 24.h),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Text(
                    "Reset Your Password",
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
                    "Please Enter new Password",
                    style: TextStyle(
                      fontSize: 16.sp,
                      color: AppColors.textSecondary,
                      fontWeight: FontWeight.w400,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                SizedBox(height: 24.h),

                // Email Field
                Text("Email", style: _labelStyle()),
                SizedBox(height: 10.h),
                CustomTextField(
                  hintText: 'Type your email',
                  controller: emailController,
                ),
                SizedBox(height: 20.h),

                // New Password Field
                Text("New Password", style: _labelStyle()),
                SizedBox(height: 10.h),
                Consumer<ResetPasswordLemurProvider>(
                  builder: (context, provider, child) {
                    return CustomTextField(
                      hintText: '**************',
                      suffixicon: provider.isPasswordVisible
                          ? 'assets/icons/eye.png'
                          : 'assets/icons/eye_off.png',
                      obscureText: !provider.isPasswordVisible,
                      suffixIcon: IconButton(
                        icon: Image.asset(
                          provider.isPasswordVisible
                              ? 'assets/icons/eye.png'
                              : 'assets/icons/eye_off.png',
                          height: 24,
                          width: 24,
                        ),
                        onPressed: provider.togglePasswordVisibility,
                      ),
                      controller: passwordController,
                    );
                  },
                ),
                SizedBox(height: 20.h),

                // Confirm Password Field
                Text("Confirm Password", style: _labelStyle()),
                SizedBox(height: 10.h),
                Consumer<ResetPasswordLemurProvider>(
                  builder: (context, provider, child) {
                    return CustomTextField(
                      hintText: '**************',
                      suffixicon: provider.isConfirmPasswordVisible
                          ? 'assets/icons/eye.png'
                          : 'assets/icons/eye_off.png',
                      obscureText: !provider.isConfirmPasswordVisible,
                      suffixIcon: IconButton(
                        icon: Image.asset(
                          provider.isConfirmPasswordVisible
                              ? 'assets/icons/eye.png'
                              : 'assets/icons/eye_off.png',
                          height: 24,
                          width: 24,
                        ),
                        onPressed: provider.toggleConfirmPasswordVisibility,
                      ),
                      controller: confirmPasswordController,
                    );
                  },
                ),
                SizedBox(height: 40.h),

                // Reset Password Button
                PrimaryButton(
                  text: 'Next',
                  onPressed: () {
                    _resetPassword(
                      context,
                      emailController,
                      passwordController,
                      confirmPasswordController,
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Password visibility toggle
  void _resetPassword(
      BuildContext context,
      TextEditingController emailController,
      TextEditingController passwordController,
      TextEditingController confirmPasswordController,
      ) async {
    final provider = Provider.of<ResetPasswordLemurProvider>(context, listen: false);

    final email = emailController.text.trim();
    final password = passwordController.text.trim();
    final confirmPassword = confirmPasswordController.text.trim();
    final otp = provider.otp; // Get OTP from provider

    // Check if password and confirm password match
    if (password != confirmPassword) {
      _showErrorDialog(context, "Passwords do not match");
      return;
    }

    provider.setLoading(true);

    try {
      // Call the reset password API
      await provider.resetPassword(email, password, otp);
      _showSuccessDialog(context);
    } catch (error) {
      provider.setLoading(false);
      _showErrorDialog(context, "server error");
    }
  }

  // Show error dialog
  void _showErrorDialog(BuildContext context, String message) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Error"),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Close"),
          ),
        ],
      ),
    );
  }

  // Show success dialog
  void _showSuccessDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Column(
          children: [
            Image.asset(
              'assets/icons/success.png',
              height: 90,
            ),
            SizedBox(height: 24.h),
            Text(
              "Password Updated Successfully",
              style: TextStyle(
                color: AppColors.textPrimary,
                fontWeight: FontWeight.w600,
                fontSize: 16.sp,
              ),
            ),
            SizedBox(height: 8.h),
            Align(
              alignment: Alignment.center,
              child: Text(
                textAlign: TextAlign.center,
                "Your new password has been saved. You can now log in.",
                style: TextStyle(
                  color: AppColors.textSecondary,
                  fontWeight: FontWeight.w400,
                  fontSize: 14.sp,
                ),
              ),
            ),
            SizedBox(height: 16.h),
            PrimaryButton(
              text: "Done",
              onPressed: () {
                Navigator.pushNamed(context, RouteNames.loginScreen); // Navigate to another screen
              },
            ),
          ],
        ),
      ),
    );
  }

  // Label style
  TextStyle _labelStyle() => TextStyle(
    color: AppColors.textPrimary,
    fontSize: 16.sp,
    fontWeight: FontWeight.w500,
  );
}
