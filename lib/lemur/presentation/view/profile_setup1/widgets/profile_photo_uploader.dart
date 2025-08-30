import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import '../../../../../cors/theme/app_colors.dart';
import '../../../viewmodels/profile_setup/profile_photo_view_model.dart';


class ProfilePhotoUploader extends StatelessWidget {
  final double size;

  const ProfilePhotoUploader({super.key, this.size = 140.0});

  @override
  Widget build(BuildContext context) {
   // final viewModel = context.watch<ProfilePhotoViewModel>();
    //final String? imagePath = viewModel.imagePath;

    return Column(
      children: [
        Text(
          'Upload Profile Photo lemur',
          style: TextStyle(
            fontSize: 24.sp,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
        SizedBox(height: 12.h),
        Text(
          'Let others know who you are — add a clear\nphoto of yourself.',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 16.sp,
            color: AppColors.textSecondary,
          ),
        ),
        SizedBox(height: 56.h),
        // Stack(
        //   alignment: Alignment.center,
        //   children: [
        //     Container(
        //       height: size.h,
        //       width: size.w,
        //       decoration: BoxDecoration(
        //         shape: BoxShape.circle,
        //         color: AppColors.borderGray.withOpacity(0.3),
        //         border: Border.all(color: AppColors.borderGray, width: 1.2),
        //       ),
        //       child: ClipOval(
        //         child: imagePath != null
        //             ? Image.file(File(imagePath), fit: BoxFit.cover)
        //             : Icon(Icons.image_outlined, size: 40.sp, color: AppColors.grey),
        //       ),
        //     ),
        //     Positioned(
        //       bottom: 10.h,
        //       right: 10.w,
        //       child: GestureDetector(
        //         onTap: () => context.read<ProfilePhotoViewModel>().uploadPhoto(),
        //         child: CircleAvatar(
        //           radius: 14.r,
        //           backgroundColor: AppColors.textBlue,
        //           child: Icon(Icons.add, color: AppColors.white, size: 16.sp),
        //         ),
        //       ),
        //     )
        //   ],
        // ),
        SizedBox(height: 16.h),
        // Text(
        //   'Use a recent photo with good lighting\nfor best results.',
        //   textAlign: TextAlign.center,
        //   style: TextStyle(fontSize: 16.sp, color: AppColors.textSecondary),
        // ),
      ],
    );
  }
}
