import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../cors/routes/route_names.dart';
import '../../../../../cors/theme/app_colors.dart';
import '../../widgets/primary_button.dart';

class TrackProgressDialog extends StatelessWidget {
  final List<ProgressStep> steps;
  final int progress;
  final VoidCallback? onSeeWork;

  const TrackProgressDialog({
    required this.steps,
    required this.progress,
    this.onSeeWork,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.r)),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
        width: 300.w,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Track Progress',
              style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w600),
            ),
            SizedBox(height: 16.h),
            ...steps.asMap().entries.map((entry) {
              int index = entry.key;
              ProgressStep step = entry.value;
              return _TimelineTile(
                time: step.time,
                stepNumber: step.stepNumber,
                title: step.title,
                isActive: index < progress,
                isLast: index == steps.length - 1,
              );
            }).toList(),
            if (progress == 4) ...[
              SizedBox(height: 24.h),
              SizedBox(
                width: double.infinity,
                height: 44.h,
                child: PrimaryButton(text: "See Work", backgroundColor: AppColors.buttonColorBlue ,onPressed: (){
                  Navigator.pushNamed(context, RouteNames.lemur_seeLemurWorkScreen);

                })
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _TimelineTile extends StatelessWidget {
  final String time;
  final String title;
  final String stepNumber;
  final bool isActive;
  final bool isLast;

  const _TimelineTile({
    required this.time,
    required this.title,
    required this.stepNumber,
    required this.isActive,
    required this.isLast,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Time Text
        SizedBox(
          width: 50.w,
          child: Padding(
            padding: EdgeInsets.only(top: 2.h),
            child: Text(
              time,
              style: TextStyle(fontSize: 12.sp, color: Colors.grey[700]),
            ),
          ),
        ),
        // Timeline
        Column(
          children: [
            Container(
              width: 16.w,
              height: 16.w,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: isActive ? Colors.green : Colors.grey[400]!,
                  width: 2.w,
                ),
                color: isActive ? Colors.green : Colors.white,
              ),
              child: isActive
                  ? Center(
                child: Container(
                  width: 6.w,
                  height: 6.w,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                ),
              )
                  : null,
            ),
            if (!isLast)
              Container(
                width: 2.w,
                height: 40.h,
                color: isActive ? Colors.green : Colors.grey[400],
              ),
          ],
        ),
        SizedBox(width: 12.w),
        // Step Number and Title Text
        Expanded(
          child: Padding(
            padding: EdgeInsets.only(top: 2.h),
            child: RichText(
              text: TextSpan(
                children: [
                  TextSpan(
                    text: "$stepNumber",
                    style: TextStyle(
                      fontWeight:
                      isActive ? FontWeight.w400 : FontWeight.normal,
                      color: isActive ? Colors.green : Colors.green,
                      fontSize: 14.sp,
                    ),
                  ),

                  TextSpan(
                    text: " ${title}",
                    style: TextStyle(
                      fontWeight:
                      isActive ? FontWeight.w400 : FontWeight.normal,
                      color: isActive ? Colors.black : Colors.black,
                      fontSize: 14.sp,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}


class ProgressStep {
  final String time;
  final String stepNumber;
  final String title;

  ProgressStep({required this.time, required this.stepNumber, required this.title});
}