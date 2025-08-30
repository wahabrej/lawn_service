import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../../cors/theme/app_colors.dart';

class DynamicRichTextLink extends StatelessWidget {
  final String regularText;
  final String linkText;
  final VoidCallback onTap;

  const DynamicRichTextLink({
    super.key,
    required this.regularText,
    required this.linkText,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return RichText(
      text: TextSpan(
        children: [
          TextSpan(
            text: regularText,
            style: TextStyle(
              fontSize: 14.sp,
              color: AppColors.textPrimary,
            ),
          ),
          TextSpan(
            text: linkText,
            style: TextStyle(
              fontSize: 14.sp,
              color: AppColors.link,
              fontWeight: FontWeight.w500,
              decoration: TextDecoration.underline,
            ),
            recognizer: TapGestureRecognizer()..onTap = onTap,
          ),
        ],
      ),
    );
  }
}
