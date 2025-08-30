import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProgressCard extends StatelessWidget {
  final int reliability;
  const ProgressCard({super.key, required this.reliability});

  @override
  Widget build(BuildContext context) {
    final remaining = (100 - reliability).clamp(0, 100);
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      decoration: BoxDecoration(
        color: Color(0xffF3F7EE),
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            "Progress to Top Lemur",
            style: TextStyle(
              color: Color(0xff299C46),
              fontSize: 14.sp,
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: 4.h),
          Text(
            remaining > 0
                ? "Keep up the good work! You're $remaining points away from earning the Top Lemur badge!"
                : "Congratulations! You've earned the Top Lemur badge!",
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Color(0xff4A4C56),
              fontWeight: FontWeight.w400,
              fontSize: 14.sp,
            ),
          ),
        ],
      ),
    );
  }
}
