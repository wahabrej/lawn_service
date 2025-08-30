import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lawn_lemur/cors/routes/route_names.dart';
import 'package:lawn_lemur/homeowner/presentation/view/widgets/primary_button.dart';

import '../dialog/feedback_dialog.dart';

class JobCompleteScreen extends StatelessWidget {
  const JobCompleteScreen({super.key});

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
              Image.asset('assets/images/success.png', height: 109, width: 109),
              SizedBox(height: 24.h),
              Text(
                "Job Completed!",
                style: TextStyle(
                  fontSize: 24.sp,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xff070707),
                ),
              ),
              SizedBox(height: 8.h),
              Text(
                "The job has been marked complete and sent for homeowner review.",
                style: TextStyle(
                  color: const Color(0xff4A4C56),
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w400,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 24.h),

              // Bonus Box
              Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
                decoration: BoxDecoration(
                  color: const Color(0xffFDF0CB),
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Image.asset('assets/icons/coin.png', height: 48, width: 48),
                    SizedBox(width: 12.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "You've earned a \$10 bonus!",
                            style: TextStyle(
                              color: const Color(0xffC26C0C),
                              fontWeight: FontWeight.w600,
                              fontSize: 16.sp,
                            ),
                          ),
                          SizedBox(height: 4.h),
                          Text(
                            "Congrats on completing\nyour first job.",
                            style: TextStyle(
                              color: const Color(0xff4A4C56),
                              fontSize: 14.sp,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              Spacer(),


              PrimaryButton(text: "Done", onPressed: (){
                Navigator.pushNamed(context, RouteNames.parentScreen);
              }),

              // Bottom Button
              // PrimaryButton(
              //   text: "Review Homeowner",
              //   // onPressed: () {
              //   //   showDialog(
              //   //     context: context,
              //   //     builder:
              //   //         (_) => FeedbackDialog(
              //   //       onSubmit: (rating, feedback) {
              //   //         print('Rating: $rating, Feedback: $feedback');
              //   //       },
              //   //     ),
              //   //   );
              //   //
              //   // },
              // ),
              SizedBox(height: 16.h),
            ],
          ),
        ),
      ),
    );
  }
}
