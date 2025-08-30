import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../cors/theme/app_colors.dart';

class PrimaryOutlineButton extends StatelessWidget {
  final String text;
  final Color? backgroundColor;
  final VoidCallback onPressed;
  final bool isLoading;

  const PrimaryOutlineButton({
    super.key,
    required this.text,
    this.backgroundColor,
    required this.onPressed,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 50.h,
      child: OutlinedButton(
        style: OutlinedButton.styleFrom(
          backgroundColor: backgroundColor ?? Colors.transparent,
          side: BorderSide(width: 1.w, color: AppColors.borderColor),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(6.r),
          ),
        ),
        onPressed:
            isLoading ? null : onPressed, // disable button during loading
        child:
            isLoading
                ? SizedBox(
                  width: 20.w,
                  height: 20.w,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    valueColor: AlwaysStoppedAnimation<Color>(
                      AppColors.borderColor,
                    ),
                  ),
                )
                : Text(
                  text,
                  style: TextStyle(
                    fontSize: 16.sp,
                    color: AppColors.borderColor,
                    fontWeight: FontWeight.w400,
                  ),
                ),
      ),
    );
  }
}
