import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../profile/edit_profile/widgets/photo_upload_widget.dart';

class UploadPhotoStep extends StatelessWidget {
  final VoidCallback onPickImage;

  const UploadPhotoStep({super.key, required this.onPickImage});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          Text(
            "Upload a lawn photo",
            style: TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 24.sp,
              color: const Color(0xff070707),
            ),
          ),
          SizedBox(height: 28.h),
          Text(
            "Add a clear photo of your lawn to help Lemurs estimate the work",
            style: TextStyle(
              color: const Color(0xffA5A5AB),
              fontSize: 16.sp,
              fontWeight: FontWeight.w400,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 16.h),
          PhotoUploadWidget(onUploadTap: onPickImage),
        ],
      ),
    );
  }
}