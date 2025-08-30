import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lawn_lemur/homeowner/presentation/view/widgets/custom_app_bar.dart';
import '../../../../../cors/routes/route_names.dart';
import '../../../../../cors/theme/app_colors.dart';

import '../../../../../views/webview/webview_screen.dart';


class AboutAppScreen extends StatelessWidget {
  const AboutAppScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      appBar: CustomAppBar(title: "About App", showBackButton: true),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // App Info Card
            Container(
              padding: EdgeInsets.all(16.w),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(12.r),
                border: Border.all(color: AppColors.borderGray),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.phone_iphone, size: 30.w, color: AppColors.textGraySecondary),
                      SizedBox(width: 12.w),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "App Name",
                            style: TextStyle(
                                fontSize: 16.sp,
                                color: AppColors.textGraySecondary,
                                fontWeight: FontWeight.w400
                            ),
                          ),
                          SizedBox(height: 2.h),
                          Text(
                            "Lawn Mowing App",
                            style: TextStyle(
                              fontSize: 15.sp,
                              fontWeight: FontWeight.w600,
                              color: AppColors.textPrimary,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(height: 16.h),
                  Row(
                    children: [
                      Text(
                        "Version",
                        style: TextStyle(
                          fontSize: 16.sp,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      Spacer(),
                      Text(
                        "2.3.3",
                        style: TextStyle(
                          fontSize: 16.sp,
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 8.h),
                  Row(
                    children: [
                      Text(
                        "Released On",
                        style: TextStyle(
                          fontSize: 16.sp,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      Spacer(),
                      Text(
                        "May 22, 2025",
                        style: TextStyle(
                          fontSize: 16.sp,
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            SizedBox(height: 20.h),

            // All items in one bordered card
            Container(
              decoration: BoxDecoration(
                color: AppColors.white,
                border: Border.all(color: AppColors.borderGray),
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Column(
                children: [
                  // _buildItem("App Designed by", onTap: () {
                  //   Navigator.pushNamed(context, RouteNames.appDesignedByScreen);
                  //   print("App Designed by tapped");
                  // }),
                  // _divider(),
                  _buildItem("Privacy Policy", onTap: () {

                    // Navigator.push(
                    //   context,
                    //   MaterialPageRoute(
                    //     builder: (context) => WebViewScreen(
                    //       url: 'https://wahabara.blogspot.com/2025/05/lawn-lemur-app-privacy-policy.html',
                    //       title: 'Privacy Policy',
                    //     ),
                    //   ),
                    // );

                    // Handle onTap action for "Privacy Policy"
                    print("Privacy Policy tapped");
                  }),
                  _divider(),
                  _buildItem("Terms of Service", onTap: () {


                    // Handle onTap action for "Terms of Service"
                    print("Terms of Service tapped");
                  }),
                  _divider(),
                  _buildItem("Contact Support", onTap: () {
                    // Handle onTap action for "Contact Support"
                    print("Contact Support tapped");
                  }),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildItem(String title, {VoidCallback? onTap}) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: 52.h,
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        alignment: Alignment.centerLeft,
        child: Row(
          children: [
            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  fontSize: 16.sp,
                  color: AppColors.textPrimary,
                ),
              ),
            ),
            Icon(
              Icons.arrow_forward_ios,
              size: 16.w,
              color: AppColors.textGraySecondary,
            ),
          ],
        ),
      ),
    );
  }

  Widget _divider() {
    return Container(
      height: 1,
      color: AppColors.borderGray,
    );
  }
}
