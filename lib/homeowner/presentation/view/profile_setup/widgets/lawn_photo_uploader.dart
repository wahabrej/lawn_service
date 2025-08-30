import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';

import '../../../../../cors/theme/app_colors.dart';

class LawnPhotoUploader extends StatefulWidget {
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
  _LawnPhotoUploaderState createState() => _LawnPhotoUploaderState();
}

class _LawnPhotoUploaderState extends State<LawnPhotoUploader> {
  File? _imageFile;

  // Function to pick image from gallery
  Future<void> _pickImage() async {
    final ImagePicker _picker = ImagePicker();
    final pickedFile = await _picker.pickImage(source: ImageSource.gallery);

    if (pickedFile != null) {
      setState(() {
        _imageFile = File(pickedFile.path);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        children: [
          SizedBox(height: 12.h),
          // Title
          Text(
            'Add a lawn photo',
            style: TextStyle(
              fontSize: 24.sp,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
            ),
          ),
          SizedBox(height: 6.h),

          // Subtitle
          Text(
            "Let's give this lawn a profile photo! Try to\nkeep your photo landscape.",
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 16.sp, color: AppColors.textSecondary),
          ),
          SizedBox(height: 20.h),

          // Upload container
          Stack(
            alignment: Alignment.center,
            clipBehavior: Clip.none, // Important to allow overflow
            children: [
              Container(
                height: widget.height.h,
                width: widget.width.w,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12.r),
                  color: AppColors.borderGray.withOpacity(0.3),
                  border: Border.all(color: AppColors.borderGray),
                ),
                child: _imageFile != null
                    ? ClipRRect(
                  borderRadius: BorderRadius.circular(12.r),
                  child: Image.file(
                    _imageFile!,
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
                  onTap: _pickImage, // Trigger image picker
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
      ),
    );
  }
}
