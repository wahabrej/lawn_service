import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../../cors/theme/app_colors.dart';

class PhotoUploadWidget extends StatelessWidget {
  final File? imageFile;
  final double height;
  final double width;
  final String? title;
  final VoidCallback onTap;

  const PhotoUploadWidget({
    super.key,
    required this.onTap,
    this.imageFile,
    this.height = 140,
    this.width = double.infinity,
    this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (title != null)
          Text(
            title!,
            style: TextStyle(
              fontSize: 14.sp,
              color: AppColors.textPrimary,
              fontWeight: FontWeight.w500,
            ),
          ),
        SizedBox(height: 12.h),
        Stack(
          alignment: Alignment.center,
          clipBehavior: Clip.none,
          children: [
            Container(
              height: height.h,
              width: width.w,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12.r),
                color: AppColors.borderGray.withOpacity(0.3),
                border: Border.all(color: AppColors.borderGray),
              ),
              child: imageFile != null && imageFile!.existsSync()
                  ? ClipRRect(
                borderRadius: BorderRadius.circular(12.r),
                child: Image.file(
                  imageFile!,
                  fit: BoxFit.cover,
                  width: double.infinity,
                ),
              )
                  : Icon(
                Icons.image_outlined,
                size: 40.sp,
                color: AppColors.grey,
              ),
            ),
            Positioned(
              bottom: -10.h,
              right: -10.w,
              child: GestureDetector(
                onTap: onTap,
                child: CircleAvatar(
                  radius: 20.r,
                  backgroundColor: AppColors.textBlue,
                  child: Icon(Icons.add, size: 16.sp, color: AppColors.white),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
