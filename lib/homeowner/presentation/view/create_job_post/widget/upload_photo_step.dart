import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import 'package:lawn_lemur/homeowner/presentation/view/profile/edit_profile/widgets/photo_upload_widget.dart';

class UploadPhotoStep extends StatefulWidget {
  final Function(File?) onPickImage;

  const UploadPhotoStep({super.key, required this.onPickImage});

  @override
  _UploadPhotoStepState createState() => _UploadPhotoStepState();
}

class _UploadPhotoStepState extends State<UploadPhotoStep> {
  File? _selectedImage;

  void _handleImagePick(File? image) {
    setState(() {
      _selectedImage = image;
    });
    widget.onPickImage(image);
  }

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
          PhotoUploadWidget(
            onTap: () async {
              final pickedFile = await ImagePicker().pickImage(source: ImageSource.gallery);
              if (pickedFile != null) {
                _handleImagePick(File(pickedFile.path));
              } else {
                print("No image selected.");
              }
            },
            imageFile: _selectedImage, // Pass the selected image here
          ),
        ],
      ),
    );
  }
}
