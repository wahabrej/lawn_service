import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../../cors/theme/app_colors.dart';
import '../../../widgets/custom_text_field.dart';

class EditProfileForm extends StatelessWidget {
  final TextEditingController nameController;
  final TextEditingController addressController;
  final TextEditingController passwordController;

  const EditProfileForm({
    super.key,
    required this.nameController,
    required this.addressController,
    required this.passwordController,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 24.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// Name Field
          Text(
            'Name*',
            style: TextStyle(
              fontSize: 14.sp,
              color: AppColors.textPrimary,
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: 8.h),
          CustomTextField(
            hintText: 'Enter Your Name',
            controller: nameController,
          ),
          SizedBox(height: 20.h),

          /// Address Field
          Text(
            'Address*',
            style: TextStyle(
              fontSize: 14.sp,
              color: AppColors.textPrimary,
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: 8.h),
          CustomTextField(
            hintText: 'Enter Your Address',
            controller: addressController,
          ),
          SizedBox(height: 20.h),

          /// Password Field
          // Text(
          //   'Password*',
          //   style: TextStyle(
          //     fontSize: 14.sp,
          //     color: AppColors.textPrimary,
          //     fontWeight: FontWeight.w500,
          //   ),
          // ),
          // SizedBox(height: 8.h),
          // CustomTextField(
          //   hintText: 'Enter Your Password',
          //   controller: passwordController,
          //   obscureText: true,
          // ),
        ],
      ),
    );
  }
}