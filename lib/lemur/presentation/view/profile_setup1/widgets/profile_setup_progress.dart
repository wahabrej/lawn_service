import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../../cors/theme/app_colors.dart';

class ProfileSetupProgress extends StatelessWidget {
  final double progress; // 0.0 to 1.0
  final VoidCallback onSkip;
  final VoidCallback? onBack;
  final bool isOnBack;
  final double height;
  final double horizontalPadding;

  const ProfileSetupProgress({
    super.key,
    required this.progress,
    required this.onSkip,
    this.onBack,
    this.isOnBack = false,
    this.height = 6.0,
    this.horizontalPadding = 20.0,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Progress Bar
        Padding(
          padding: EdgeInsets.symmetric(horizontal: horizontalPadding.w),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(50.r),
            child: LinearProgressIndicator(
              value: progress.clamp(0.0, 1.0),
              minHeight: height.h,
              backgroundColor: AppColors.borderGray,
              valueColor: AlwaysStoppedAnimation<Color>(AppColors.textBlue),
            ),
          ),
        ),
        SizedBox(height: 18.h),

        // Back and Skip Row
        Padding(
          padding: EdgeInsets.symmetric(horizontal: horizontalPadding.w),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                isOnBack
                    ? GestureDetector(
                      onTap: onBack,
                      child: SvgPicture.asset(
                        'assets/icons/arrow_back.svg',
                        height: 16.h,
                        width: 16.w,
                      ),
                    )
                    : SizedBox(width: 24.w),
                GestureDetector(
                  onTap: onSkip,
                  child: Text(
                    'Skip',
                    style: TextStyle(
                      fontSize: 16.sp,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
