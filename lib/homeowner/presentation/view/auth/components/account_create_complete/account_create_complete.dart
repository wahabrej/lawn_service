import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../../cors/routes/route_names.dart';
import '../../../../../../cors/theme/app_colors.dart';

class AccountCreateComplete extends StatelessWidget {
  const AccountCreateComplete({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.yellowBackground,
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            SizedBox(height: 60.h), // Top space

            Column(
              children: [
                Text(
                  "Welcome to\nLawn Lemur!",
                  style: TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 32.sp,
                    fontWeight: FontWeight.w600,
                    height: 1.3,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 12.h),
                Text(
                  "Your account has been created.",
                  style: TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w400,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),

            Stack(
              alignment: Alignment.bottomCenter,
              children: [
                Image.asset(
                  'assets/images/success_screen.png',
                  width: double.infinity,
                  height: 480.h,
                  fit: BoxFit.cover,
                ),

                Padding(
                  padding: EdgeInsets.only(bottom: 30.h),
                  child: Column(
                    children: [
                      SizedBox(
                        width: 300.w,
                        child: OutlinedButton(
                          style: OutlinedButton.styleFrom(
                            padding: EdgeInsets.symmetric(
                              horizontal: 85,
                              vertical: 16,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(6),
                            ),
                            side: BorderSide(
                              width: 1,
                              color: AppColors.yellowBackground,
                            ),
                          ),
                          onPressed: () {
                            Navigator.pushNamed(
                              context,
                              RouteNames.profileSetup,
                            );
                          },
                          child: Text(
                            'Set Up Profile',
                            style: TextStyle(
                              color: AppColors.yellowBackground,
                              fontWeight: FontWeight.w400,
                              fontSize: 18.sp,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 12.h),
                      GestureDetector(
                        onTap: () {
                          Navigator.pushNamed(context, RouteNames.parentScreens);

                        },
                        child: Text(
                          "Skip for now",
                          style: TextStyle(
                            fontSize: 16.sp,
                            color: Color(0xffA9C88E),
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
