import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../cors/theme/app_colors.dart';
import '../../../../../homeowner/presentation/view/widgets/custom_text_field.dart';

class LawnPhotoUploader extends StatelessWidget {
  final VoidCallback onUploadTap;
  final String? imagePath;
  final double height;
  final double width;

  const LawnPhotoUploader({
    super.key,
    required this.onUploadTap,
    this.imagePath,
    this.height = 140,
    this.width = double.infinity,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 12.h),
          Text(
            'Select Bank*',
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
            ),
          ),
          SizedBox(height: 6.h),
          DropdownButtonFormField<String>(
            decoration: InputDecoration(
              border: OutlineInputBorder(
                borderSide: BorderSide(color: Color(0xffE9E9EA)),
                borderRadius: BorderRadius.circular(8.r),
              ),
              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Color(0xffE9E9EA)),
                borderRadius: BorderRadius.circular(8.r),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Color(0xffE9E9EA)),
                borderRadius: BorderRadius.circular(8.r),
              ),
              contentPadding: EdgeInsets.symmetric(
                horizontal: 12.w,
                vertical: 14.h,
              ),
            ),
            hint: Text("Choose your bank"),
            items:
                [
                  "Bank Asia",
                  "BRAC Bank",
                  "Dutch-Bangla Bank",
                  "Islami Bank",
                  "Nagad",
                  "bKash",
                ].map((bank) {
                  return DropdownMenuItem(value: bank, child: Text(bank));
                }).toList(),
            onChanged: (value) {
              // Handle bank change
            },
          ),
          SizedBox(height: 16.h),
          Text(
            'Account Number*',
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
            ),
          ),
          SizedBox(height: 6.h),
          CustomTextField(hintText: '80877324634'),
          SizedBox(height: 16.h),
          Text(
            'Account Name*',
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
            ),
          ),
          SizedBox(height: 6.h),
          CustomTextField(hintText: 'Account Name'),
          SizedBox(height: 16.h),
          Text(
            'Account Type*',
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
            ),
          ),
          SizedBox(height: 6.h),
          DropdownButtonFormField<String>(
            decoration: InputDecoration(
              border: OutlineInputBorder(
                borderSide: BorderSide(color: Color(0xffE9E9EA)),
                borderRadius: BorderRadius.circular(8.r),
              ),
              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Color(0xffE9E9EA)),
                borderRadius: BorderRadius.circular(8.r),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Color(0xffE9E9EA)),
                borderRadius: BorderRadius.circular(8.r),
              ),
              contentPadding: EdgeInsets.symmetric(
                horizontal: 12.w,
                vertical: 14.h,
              ),
            ),
            hint: Text("Select account type"),
            items:
                ["Savings", "Current", "Mobile Wallet"].map((type) {
                  return DropdownMenuItem(value: type, child: Text(type));
                }).toList(),
            onChanged: (value) {
              // Handle type change
            },
          ),
        ],
      ),
    );
  }
}
