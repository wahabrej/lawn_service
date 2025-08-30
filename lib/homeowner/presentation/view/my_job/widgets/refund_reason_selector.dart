import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../cors/theme/app_colors.dart';

class RefundReasonSelector extends StatelessWidget {
  final void Function(String)? onReasonSelected;
  final String? selectedReason;

  const RefundReasonSelector({
    super.key,
    this.onReasonSelected,
    this.selectedReason,
  });

  @override
  Widget build(BuildContext context) {
    final reasons = ["Didn't show up", "Work not completed", "Poor quality"];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Center(
          child: Text(
            "We're sorry to hear that something's wrong.\nPlease select a problem to continue.",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 16.sp,
              color: AppColors.textGraySecondary,
            ),
          ),
        ),
        SizedBox(height: 24.h),
        Text(
          'Select reasons for refund',
          style: TextStyle(
            fontSize: 16.sp,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
        SizedBox(height: 16.h),
        ...reasons.map((reason) => Padding(
          padding: EdgeInsets.only(bottom: 12.h),
          child: SizedBox(
            width: double.infinity,
            height: 48.h,
            child: OutlinedButton(
              onPressed: () => onReasonSelected?.call(reason),
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.textBlue,
                side: BorderSide(
                  color: selectedReason == reason
                      ? AppColors.buttonColorBlue
                      : AppColors.textBlue,
                ),
                backgroundColor: selectedReason == reason
                    ? AppColors.buttonColorBlue.withOpacity(0.1)
                    : null,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8.r),
                ),
              ),
              child: Text(
                reason,
                style: TextStyle(
                  fontSize: 15.sp,
                  fontWeight: FontWeight.w500,
                  color: selectedReason == reason
                      ? AppColors.buttonColorBlue
                      : AppColors.textBlue,
                ),
              ),
            ),
          ),
        )),
      ],
    );
  }
}
