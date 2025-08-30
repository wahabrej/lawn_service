import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AboutLemur extends StatelessWidget {
  const AboutLemur({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "About Lemur",
          style: TextStyle(
            color: Color(0xff070707),
            fontWeight: FontWeight.w500,
            fontSize: 18.sp,
          ),
        ),
        SizedBox(height: 8.h),
        RichText(
          text: TextSpan(
            children: [
              TextSpan(
                text:
                    "Hi! I’m Alex your local lawn care specialist. With 2+ years of hands-on lawn mowing and yard maintenance experience, I take pride in keeping lawns clean, trimmed, and picture... ",
                style: TextStyle(
                  color: Color(0xff777980),
                  fontWeight: FontWeight.w400,
                  fontSize: 14.sp,
                ),
              ),
              TextSpan(
                text: "View More",
                style: TextStyle(
                  color: Color(0xff1877F2),
                  fontWeight: FontWeight.w400,
                  fontSize: 14.sp,
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 16.h),
        Text(
          "Reviews",
          style: TextStyle(
            color: Color(0xff070707),
            fontWeight: FontWeight.w500,
            fontSize: 18.sp,
          ),
        ),
        SizedBox(height: 12.h),
        Row(
          children: [
            Image.asset("assets/icons/rating.png", height: 20),
            SizedBox(width: 4.w),
            Text("4.8", style: TextStyle(fontWeight: FontWeight.bold)),
            SizedBox(width: 4.w),
            Text("(100  review)", style: TextStyle(color: Colors.grey)),
          ],
        ),
      ],
    );
  }
}
