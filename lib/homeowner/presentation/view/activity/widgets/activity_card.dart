import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../cors/theme/app_colors.dart';
import '../../../../domain/entities/activity/activity_item.dart';


class ActivityCard extends StatelessWidget {
  final ActivityItem activity;

  const ActivityCard({super.key, required this.activity});

  @override
  Widget build(BuildContext context) {
    final imagePath = _getImageAssetPath(activity.type);
    //final iconColor = _getIconColor(activity.type);

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image instead of Icon
          Padding(
            padding: EdgeInsets.only(top: 6.h),
            child: Image.asset(imagePath, width: 20.w, height: 20.w),
          ),
          SizedBox(width: 12.w),

          // Text Content
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Title + Message
                RichText(
                  text: TextSpan(
                    style: TextStyle(
                      fontSize: 14.sp,
                      color: AppColors.textPrimary,
                      height: 1.4,
                    ),
                    children: [
                      TextSpan(
                        text: '${activity.title}: ',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 16.sp,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      TextSpan(
                        text: activity.message,
                        style: TextStyle(
                          fontSize: 16.sp,
                          color: AppColors.textGray,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 4.h),

                // Time
                Text(
                  activity.time,
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: AppColors.textGray,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _getImageAssetPath(String type) {
    switch (type) {
      case 'job_accepted':
        return 'assets/icons/job_accepted.png';
      case 'eta_update':
        return 'assets/icons/pin.png';
      case 'job_complete':
        return 'assets/icons/green_circle.png';
      case 'payment_successful':
        return 'assets/icons/payment_success.png';
      default:
        return 'assets/icons/pin.png';
    }
  }

  // Color _getIconColor(String type) {
  //   switch (type) {
  //     case 'job_accepted':
  //       return AppColors.buttonColor;
  //     case 'eta_update':
  //       return Colors.red;
  //     case 'job_complete':
  //       return AppColors.textGreenSecondary;
  //     case 'payment_successful':
  //       return AppColors.;
  //     default:
  //       return AppColors.grey;
  //   }
  // }
}
