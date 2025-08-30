import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../../cors/theme/app_colors.dart';

class SelectedPhotoWidget extends StatefulWidget {
  final String imagePath;
  final double height;
  final double width;
  final String? title;
  final Function(File file) onImagePicked;

  const SelectedPhotoWidget({
    super.key,
    required this.imagePath,
    required this.onImagePicked,
    this.height = 140,
    this.width = double.infinity,
    this.title,
  });

  @override
  _SelectedPhotoWidgetState createState() => _SelectedPhotoWidgetState();
}

class _SelectedPhotoWidgetState extends State<SelectedPhotoWidget> {
  late String _imagePath;

  @override
  void initState() {
    super.initState();
    _imagePath = widget.imagePath;
  }

  Future<void> _pickImage() async {
    final ImagePicker picker = ImagePicker();
    final XFile? pickedFile = await picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      final file = File(pickedFile.path);
      setState(() {
        _imagePath = file.path;
      });
      widget.onImagePicked(file);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.title != null) Text(widget.title!),
        SizedBox(height: 12.h),
        Stack(
          alignment: Alignment.center,
          clipBehavior: Clip.none,
          children: [
            Container(
              height: widget.height.h,
              width: widget.width.w,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12.r),
                color: AppColors.borderGray.withOpacity(0.3),
                border: Border.all(color: AppColors.borderGray),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12.r),
                child: _imagePath.startsWith('assets/')
                    ? Image.asset(_imagePath, fit: BoxFit.cover, width: double.infinity)
                    : Image.file(File(_imagePath), fit: BoxFit.cover, width: double.infinity),
              ),
            ),
            Positioned(
              bottom: -10.h,
              right: -10.w,
              child: GestureDetector(
                onTap: _pickImage,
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
