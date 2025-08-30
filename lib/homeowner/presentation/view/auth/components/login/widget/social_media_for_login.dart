import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../../cors/routes/route_names.dart';
import '../../../../../../../cors/theme/app_colors.dart';

class SocialMediaForLogin extends StatelessWidget {
  const SocialMediaForLogin({super.key});
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: 17.h),
        Row(
          children: [
            Expanded(child: Divider(thickness: 1, color: Colors.grey.shade300)),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 8.w),
              child: Text(
                "Or Join With",
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w400,
                  color: Color(0xffA5A5AB),
                ),
              ),
            ),
            Expanded(child: Divider(thickness: 1, color: Colors.grey.shade300)),
          ],
        ),

        SizedBox(height: 20.h),

        // Social Media Icons
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _socialIcon("assets/icons/google.png"),
            SizedBox(width: 16.w),
            _socialIcon("assets/icons/apple.png"),
            SizedBox(width: 16.w),
            _socialIcon("assets/icons/facebook.png"),
            SizedBox(width: 16.w),
            _socialIcon("assets/icons/tiktok.png"),
          ],
        ),

        SizedBox(height: 24.h),

        // Sign In Text
        RichText(
          text: TextSpan(
            children: [
              TextSpan(
                text: "Don't Have an account? ",
                style: TextStyle(fontSize: 14.sp, color: AppColors.textPrimary),
              ),
              TextSpan(
                text: "Sign Up",
                style: TextStyle(
                  fontSize: 14.sp,
                  color: AppColors.link,
                  fontWeight: FontWeight.w500,
                  decoration:
                      TextDecoration.underline, // Optional for link style
                ),
                recognizer:
                    TapGestureRecognizer()
                      ..onTap = () {
                        Navigator.pushNamed(context, RouteNames.loginScreen);
                      },
              ),
            ],
          ),
        ),
      ],
    );
  }

  // Social Icon Builder
  Widget _socialIcon(String assetPath) {
    return Container(
      width: 50.w,
      height: 50.w,
      padding: EdgeInsets.all(10.w),
      decoration: BoxDecoration(
        color: Colors.transparent,
        border: Border.all(color: Colors.grey.shade300),
        shape: BoxShape.circle,
      ),
      child: Image.asset(assetPath, fit: BoxFit.contain),
    );
  }
}
