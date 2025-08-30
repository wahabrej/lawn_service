import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import 'package:provider/provider.dart';
import '../../../../../cors/theme/app_colors.dart';
import '../../../viewmodels/profile_setup/multi_step_provider.dart';

class UploadProfilePhotoStep extends StatelessWidget {
  const UploadProfilePhotoStep({super.key});

  Future<void> _pickImage(BuildContext context) async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      final imageFile = File(pickedFile.path);
      Provider.of<MultiStepProvider>(
        context,
        listen: false,
      ).setProfilePhoto(imageFile);
      Provider.of<MultiStepProvider>(context, listen: false).avatar =
          imageFile; // Sync with avatar
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<MultiStepProvider>(context);
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            'Upload Profile Photo',
            style: TextStyle(
              fontSize: 20.sp,
              fontWeight: FontWeight.w600,
              color: const Color(0xff070707),
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 16.h),
          Text(
            'Let others know who you are — add a clear photo of yourself.',
            style: TextStyle(
              fontSize: 14.sp,
              fontWeight: FontWeight.w400,
              color: const Color(0xff777980),
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 20.h),
          Stack(
            alignment: Alignment.center,
            children: [
              Container(
                height: 150.h,
                width: 150.w,
                decoration: BoxDecoration(
                  border: Border.all(color: const Color(0xffE9E9EA)),
                  borderRadius: BorderRadius.circular(75.r),
                  color: Colors.grey[200],
                ),
              ),
              Container(
                height: 120.h,
                width: 120.w,
                decoration: BoxDecoration(
                  border: Border.all(color: const Color(0xff1877F2), width: 2),
                  borderRadius: BorderRadius.circular(60.r),
                ),
                child: ClipOval(
                  child:
                      provider.profilePhoto != null
                          ? Image.file(
                            provider.profilePhoto!,
                            fit: BoxFit.cover,
                            width: 120.w,
                            height: 120.h,
                          )
                          : Icon(
                            Icons.image_outlined,
                            size: 40.sp,
                            color: AppColors.grey,
                          ),
                ),
              ),
              Positioned(
                bottom: 0,
                right: 0,
                child: GestureDetector(
                  onTap: () => _pickImage(context),
                  child: Container(
                    padding: EdgeInsets.all(8.w),
                    decoration: const BoxDecoration(
                      color: Color(0xff1877F2),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.add, color: Colors.white, size: 20),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 16.h),
          Text(
            'Use a recent photo with good lighting for best results',
            style: TextStyle(
              fontSize: 12.sp,
              fontWeight: FontWeight.w400,
              color: const Color(0xffA5A5AB),
            ),
            textAlign: TextAlign.center,
          ),
          const Spacer(),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextButton(
                onPressed: () {
                  provider.setProfilePhoto(null);
                  provider.avatar = null;
                },
                child: Text(
                  'Re-upload',
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: const Color(0xff2A9C46),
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
