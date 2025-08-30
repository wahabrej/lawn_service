import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TermAndCondition extends StatelessWidget {
  const TermAndCondition({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        shadowColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        iconTheme: IconThemeData(color: Colors.black),
        title: Text("Terms and Conditions"),
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.all(16.w),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Terms and Conditions',
                style: TextStyle(
                  fontSize: 24.sp,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              SizedBox(height: 20.h),
              Text(
                'Please read these Terms and Conditions carefully before using our service.',
                style: TextStyle(fontSize: 16.sp, color: Colors.black),
              ),
              SizedBox(height: 16.h),

              /// Section 1 - Introduction
              Text(
                '1. Introduction',
                style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 6.h),
              Text(
                'By using this app, you agree to comply with the terms outlined in this document. If you disagree, please do not use our service.',
                style: TextStyle(fontSize: 16.sp, color: Colors.black54),
              ),
              SizedBox(height: 20.h),

              /// Section 2 - User Responsibilities
              Text(
                '2. User Responsibilities',
                style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 6.h),
              Text(
                'You agree to use our service responsibly and not engage in activities that may harm others or breach our policies.',
                style: TextStyle(fontSize: 16.sp, color: Colors.black54),
              ),
              SizedBox(height: 20.h),

              /// Section 3 - Privacy and Data Use
              Text(
                '3. Privacy and Data Use',
                style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 6.h),
              Text(
                'Your privacy is important to us. Please review our Privacy Policy for detailed information on how we handle your personal data.',
                style: TextStyle(fontSize: 16.sp, color: Colors.black54),
              ),
              SizedBox(height: 20.h),

              /// Section 4 - Liability Limitations
              Text(
                '4. Liability Limitations',
                style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 6.h),
              Text(
                'We are not liable for any damages resulting from the use of our service. Please use our service at your own risk.',
                style: TextStyle(fontSize: 16.sp, color: Colors.black54),
              ),
              SizedBox(height: 20.h),

              /// Section 5 - Termination of Service
              Text(
                '5. Termination of Service',
                style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 6.h),
              Text(
                'We reserve the right to terminate or suspend your account if you violate any of these terms.',
                style: TextStyle(fontSize: 16.sp, color: Colors.black54),
              ),
              SizedBox(height: 20.h),

              /// Section 6 - Changes to Terms
              Text(
                '6. Changes to Terms',
                style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 6.h),
              Text(
                'We may update these Terms and Conditions from time to time. You will be notified of any significant changes.',
                style: TextStyle(fontSize: 16.sp, color: Colors.black54),
              ),
              SizedBox(height: 20.h),

              /// Section 7 - Contact Information
              Text(
                '7. Contact Information',
                style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 6.h),
              Text(
                'For any questions or concerns regarding these terms, please contact us at support@example.com.',
                style: TextStyle(fontSize: 16.sp, color: Colors.black54),
              ),
              SizedBox(height: 30.h),
            ],
          ),
        ),
      ),
    );
  }
}
