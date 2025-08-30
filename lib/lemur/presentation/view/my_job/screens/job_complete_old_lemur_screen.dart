import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lawn_lemur/cors/routes/route_names.dart';
import 'package:lawn_lemur/homeowner/presentation/view/widgets/primary_button.dart';

import '../../../../../homeowner/presentation/view/my_job/dialog/feedback_dialog.dart';

class JobCompleteOldLemurScreen extends StatelessWidget {
  const JobCompleteOldLemurScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: 32.h),
              Image.asset('assets/icons/success.png', height: 109, width: 109),
              SizedBox(height: 24.h),
              Text(
                "Job Completed",
                style: TextStyle(
                  fontSize: 24.sp,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xff070707),
                ),
              ),
              SizedBox(height: 8.h),
              Text(
                "Great work! The job has been marked complete and sent for Lemur review.",
                style: TextStyle(
                  color: const Color(0xff4A4C56),
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w400,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 24.h),

              // Bonus Box
              // Container(
              //   width: double.infinity,
              //   padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
              //   decoration: BoxDecoration(
              //     color: const Color(0xffF3F7EE),
              //     borderRadius: BorderRadius.circular(8.r),
              //   ),
              //   child: Column(
              //     children: [
              //
              //       SizedBox(width: 12.w),
              //       // Text(
              //       //   "Job ID: #1234",
              //       //   style: TextStyle(
              //       //     color: const Color(0xff4A4C56),
              //       //     fontWeight: FontWeight.w400,
              //       //     fontSize: 14.sp,
              //       //   ),
              //       // ),
              //      // SizedBox(height: 4.h),
              //       // Text(
              //       //   "\$49",
              //       //   style: TextStyle(
              //       //     color: const Color(0xff299C46),
              //       //     fontSize: 24.sp,
              //       //     fontWeight: FontWeight.w600,
              //       //   ),
              //       // ),
              //       // Text(
              //       //   "Total Earned",
              //       //   style: TextStyle(
              //       //     color: const Color(0xff070707),
              //       //     fontSize: 16.sp,
              //       //     fontWeight: FontWeight.w500
              //       //   ),
              //       // ),
              //     ],
              //   ),
              // ),
              Spacer(),

              // Bottom Button
              PrimaryButton(
                text: "Done",
                onPressed: () {
                  Navigator.pushNamed(context, RouteNames.parentScreen);
                },
              ),
              SizedBox(height: 16.h),
            ],
          ),
        ),
      ),
    );
  }
}
