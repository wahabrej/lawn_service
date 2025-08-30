import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../cors/routes/route_names.dart';
import '../lemur/presentation/view/widgets/primary_button.dart';

class ChooseAccount extends StatelessWidget {
  const ChooseAccount({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Image (Illustration or Logo)
              Image.asset(
                'assets/app_icons/choose_account.png',
                width: 280.w,
                height: 280.h,
                fit: BoxFit.contain,
              ),

              SizedBox(height: 47.h),

              // Title
              Text(
                "What Do You Need?",
                style: TextStyle(
                  color: const Color(0xff070707),
                  fontWeight: FontWeight.w600,
                  fontSize: 32.sp,
                ),
                textAlign: TextAlign.center,
              ),

              SizedBox(height: 12.h),

              // Subtitle
              Text(
                "Select the type of account\nyou need",
                style: TextStyle(
                  color: const Color(0xff4A4C56),
                  fontWeight: FontWeight.w400,
                  fontSize: 20.sp,
                ),
                textAlign: TextAlign.center,
              ),

              SizedBox(height: 32.h),

              SizedBox(
                width: double.infinity,
                height: 50.h,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xffFBDE8C),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(6.r),
                    ),
                  ),
                  onPressed: () {
                    Navigator.pushNamed(context, RouteNames.registerScreen);
                  },
                  child: Text(
                    "I need my lawn moved",
                    style: TextStyle(
                      fontSize: 16.sp,
                      color: Color(0xff070707),
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
              ),

              SizedBox(height: 12.h),

              PrimaryButton(
                text: "I'm here to mow some lawns",
                backgroundColor: Color(0xff2A9C46),
                onPressed: () {
                  Navigator.pushNamed(context, RouteNames.lemur_registerScreen);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
