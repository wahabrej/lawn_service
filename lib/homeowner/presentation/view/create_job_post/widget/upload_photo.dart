import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import 'package:lawn_lemur/homeowner/presentation/view/profile/edit_profile/widgets/photo_upload_widget.dart';
import 'package:path/path.dart' as path;
import 'package:permission_handler/permission_handler.dart';

class UploadPhotoStep extends StatelessWidget {
  final Function(File?) onPickImage;

  const UploadPhotoStep({super.key, required this.onPickImage});

  Future<bool> _requestGalleryPermission() async {
    var status = await Permission.photos.status;
    if (!status.isGranted) {
      status = await Permission.photos.request();
    }
    return status.isGranted;
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          Text(
            'Upload a lawn photo',
            style: TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 24.sp,
              color: const Color(0xff070707),
            ),
          ),
          SizedBox(height: 28.h),
          Text(
            'Add a clear photo of your lawn to help Lemurs estimate the work',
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
              final hasPermission = await _requestGalleryPermission();
              if (!hasPermission) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Gallery access denied. Please allow permission in settings.')),
                );
                print('Gallery permission denied.');
                return;
              }

              final pickedFile = await ImagePicker().pickImage(source: ImageSource.gallery);
              if (pickedFile != null) {
                final imageFile = File(pickedFile.path);
                print('Image picked in UploadPhotoStep:');
                print('Image Path: ${pickedFile.path}');
                print('Image Name: ${path.basename(pickedFile.path)}');
                print('File exists: ${imageFile.existsSync()}');
                onPickImage(imageFile);
              } else {
                print('No image selected in UploadPhotoStep.');
                onPickImage(null);
              }
            },
          ),
        ],
      ),
    );
  }
}