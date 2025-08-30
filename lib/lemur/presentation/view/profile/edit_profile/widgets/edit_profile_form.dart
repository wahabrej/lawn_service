import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../cors/theme/app_colors.dart';
import '../../../widgets/custom_text_field.dart';

class EditProfileForm extends StatelessWidget {
  final TextEditingController nameController;
  final TextEditingController addressController;
  final TextEditingController bioController;
 // final TextEditingController passwordController;

  const EditProfileForm({
    super.key,
    required this.nameController,
    required this.addressController,
    required this.bioController,
  //  required this.passwordController,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 24.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Name*', style: _labelStyle()),
          SizedBox(height: 8.h),
          CustomTextField(hintText: 'Enter Your Name', controller: nameController),
          SizedBox(height: 20.h),
          Text('Bio*', style: _labelStyle()),
          SizedBox(height: 8.h),
          CustomTextField(maxLines: 4, hintText: 'Write about yourself', controller: bioController),
          SizedBox(height: 20.h),
          Text('Address*', style: _labelStyle()),
          SizedBox(height: 8.h),
          CustomTextField(hintText: 'Enter Your Address', controller: addressController),
         // SizedBox(height: 20.h),
        //  Text('Password*', style: _labelStyle()),
         // SizedBox(height: 8.h),
        //  CustomTextField(hintText: 'Enter Your Password', controller: passwordController),
        ],
      ),
    );
  }

  TextStyle _labelStyle() {
    return TextStyle(
      fontSize: 14.sp,
      color: AppColors.textPrimary,
      fontWeight: FontWeight.w500,
    );
  }
}

