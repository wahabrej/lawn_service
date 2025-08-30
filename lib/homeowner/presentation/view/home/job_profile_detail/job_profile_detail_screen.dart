import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lawn_lemur/homeowner/presentation/view/home/job_profile_detail/widget/about_lemur.dart';
import 'package:lawn_lemur/homeowner/presentation/view/home/job_profile_detail/widget/rating_card.dart';
import 'package:lawn_lemur/homeowner/presentation/view/home/job_profile_detail/widget/review_widget.dart';

class JobProfileDetailScreen extends StatelessWidget {
  const JobProfileDetailScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,

        surfaceTintColor: Colors.transparent,
        title: Text(
          "Job Profile Detail",
          style: TextStyle(
            color: Color(0xff070707),
            fontWeight: FontWeight.w600,
            fontSize: 18.sp,
          ),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: 80),
              // Profile Image + Badge Stack
              Stack(
                clipBehavior: Clip.none,
                alignment: Alignment.center,
                children: [
                  // Profile image (on top)
                  Positioned(
                    bottom: 13,
                    child: ClipOval(
                      child: Image.asset(
                        'assets/images/user_1.png',
                        height: 80.h,
                        width: 80.w,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),

                  // Badge (underneath)
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 10.w,
                      vertical: 4.h,
                    ),
                    decoration: BoxDecoration(
                      color: Color(0xffF3F7EE),
                      borderRadius: BorderRadius.circular(100),
                      border: Border.all(color: const Color(0xffE9E9EA)),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 4,
                          offset: Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Image.asset("assets/icons/cap.png", height: 20.h),
                        SizedBox(width: 6.w),
                        Text(
                          "Top Lemur",
                          style: TextStyle(
                            color: Color(0xff299C46),
                            fontWeight: FontWeight.w500,
                            fontSize: 13.sp,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              SizedBox(height: 8.h), // leave space after profile image
              Text(
                "Jacob W.",
                style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold),
              ),

              SizedBox(height: 10.h),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
                decoration: BoxDecoration(
                  color: const Color(0xffFDF0CB),
                  borderRadius: BorderRadius.circular(20.r),
                ),
                child: Text(
                  "Previously Hired",
                  style: TextStyle(
                    color: const Color(0xff777980),
                    fontSize: 12.sp,
                  ),
                ),
              ),

              SizedBox(height: 20.h),
              RatingCard(),

              SizedBox(height: 16.h),
              AboutLemur(),
              SizedBox(height: 12.h),
              Divider(),
             // ReviewWidget( ),
            ],
          ),
        ),
      ),
    );
  }
}
