import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../cors/theme/app_colors.dart';
import '../../widgets/primary_button.dart';
import '../../widgets/primary_outline_button.dart';

class ProfileActionButtons extends StatelessWidget {
  final VoidCallback onReupload;
  final VoidCallback onSubmit;
  final bool isLoading;

  const ProfileActionButtons({
    super.key,
    required this.onReupload,
    required this.onSubmit,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Row(
        children: [
          // Re-upload Button
          Expanded(
            child: PrimaryOutlineButton(
              text: "Re-upload",
              onPressed: onReupload,
              isLoading: false,
            ),
          ),
          SizedBox(width: 12.w),

          // Submit Button
          Expanded(
            child: PrimaryButton(
              text: "Submit",
              onPressed: onSubmit,
              backgroundColor: AppColors.buttonColor,
            ),
          ),
        ],
      ),
    );
  }
}
