import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../cors/routes/route_names.dart';
import '../../widgets/primary_button.dart';
class JobPostWidget extends StatelessWidget {
  const JobPostWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Post Jobs",
          style: TextStyle(
            color: Color(0xff070707),
            fontSize: 18.sp,
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 12.h),
        Container(
          padding: EdgeInsets.all(16.r),
          decoration: BoxDecoration(
            color: Colors.transparent,
            border: Border.all(color: Color(0xffE9E9EA)),
            borderRadius: BorderRadius.circular(16.r),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Image.asset('assets/images/post_job.png'),
              Text(
                "Need Your Lawn Mowed?",
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 18.sp,
                  color: Color(0xff299C46),
                ),
              ),
              SizedBox(height: 8.h),
              Text(
                textAlign: TextAlign.center,
                "Post a job now and find reliable Lemurs near you.",
                style: TextStyle(
                  fontWeight: FontWeight.w400,
                  fontSize: 14.sp,
                  color: Color(0xff777980),
                ),
              ),
              SizedBox(height: 12.h),

              PrimaryButton(text: "Post a Job", onPressed: () {

                Navigator.pushNamed(context, RouteNames.lemur_createPostScreen);
              }),
            ],
          ),
        ),
      ],
    );
  }
}
