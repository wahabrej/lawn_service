import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../widgets/primary_button.dart';
import '../dialog/feedback_dialog.dart';

class MowingCompletedScreen extends StatelessWidget {
  const MowingCompletedScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Green check icon with radiating effect (placeholder image or animation)
              Image.asset('assets/images/success.png', scale: 1.8),
              SizedBox(height: 24.h),

              Text(
                'Mowing Completed',
                style: TextStyle(
                  fontSize: 24.sp,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              SizedBox(height: 8.h),
              Text(
                'Your lawn service is complete. Let us know\nhow the Lemur did!',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16.sp,
                  color: Colors.grey[600],
                ),
              ),
              SizedBox(height: 48.h),

              // Green "Review Lemur" button
              // SizedBox(
              //   width: double.infinity,
              //   height: 48.h,
              //   child: PrimaryButton(text: "Review Lemur", onPressed: () {
              //     showDialog(
              //       context: context,
              //       builder: (_) => FeedbackDialog(
              //         onSubmit: (rating, feedback) {
              //           print('Rating: $rating, Feedback: $feedback');
              //         },
              //       ),
              //     );
              //   })
              // ),
            ],
          ),
        ),
      ),
    );
  }
}
