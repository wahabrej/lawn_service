import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../cors/theme/app_colors.dart';
import '../../widgets/primary_button.dart';

class RefundAdditionalInfoForm extends StatelessWidget {
  final TextEditingController reasonController = TextEditingController();

  RefundAdditionalInfoForm({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Other',
          style: TextStyle(
            fontSize: 16.sp,
            fontWeight: FontWeight.w500,
            color: AppColors.textPrimary,
          ),
        ),
        SizedBox(height: 8.h),
        Container(
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.borderGray),
            borderRadius: BorderRadius.circular(8.r),
          ),
          padding: EdgeInsets.symmetric(horizontal: 12.w),
          child: TextField(
            controller: reasonController,
            maxLines: 3,
            decoration: InputDecoration(
              hintText: 'Write other reasons..',
              border: InputBorder.none,
              hintStyle: TextStyle(color: AppColors.grey, fontSize: 13.sp),
            ),
            style: TextStyle(
              fontSize: 14.sp,
              color: AppColors.textPrimary,
            ),
          ),
        ),
        SizedBox(height: 24.h),
        Text(
          'Upload supporting file (optional)',
          style: TextStyle(
            fontSize: 16.sp,
            fontWeight: FontWeight.w500,
            color: AppColors.textPrimary,
          ),
        ),
        SizedBox(height: 8.h),
        GestureDetector(
          onTap: () {
            // Add your file picker logic here
          },
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 14.h),
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.borderGray),
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: Row(
              children: [
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
                  decoration: BoxDecoration(
                    color: Color(0xFFF9F9F9),
                    borderRadius: BorderRadius.circular(4.r),
                  ),
                  child: Text(
                    'Choose files',
                    style: TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 13.sp,
                    ),
                  ),
                ),
                SizedBox(width: 12.w),
                Text(
                  'No file chosen',
                  style: TextStyle(
                    fontSize: 13.sp,
                    color: AppColors.grey,
                  ),
                ),
              ],
            ),
          ),
        ),
        SizedBox(height: 32.h),
        SizedBox(
          width: double.infinity,
          height: 48.h,
          child: PrimaryButton(text: "Request Refund", backgroundColor: AppColors.buttonColorBlue, onPressed: (){})
        ),
      ],
    );
  }
}
