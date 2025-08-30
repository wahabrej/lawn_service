import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../cors/routes/route_names.dart';
import '../../../../../cors/theme/app_colors.dart';
import '../../widgets/custom_text_field.dart';
import '../../widgets/primary_button.dart';

class AddAddressForm extends StatelessWidget {
  final TextEditingController addressController = TextEditingController();
  final TextEditingController aptController = TextEditingController();
  final TextEditingController cityController = TextEditingController();
  final TextEditingController stateController = TextEditingController();
  final TextEditingController postalCodeController = TextEditingController();
  AddAddressForm({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(20.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Text(
              'Add Address',
              style: TextStyle(fontSize: 24.sp, fontWeight: FontWeight.w600),
            ),
          ),
          SizedBox(height: 20.h),

          Text('Address*', style: _labelStyle()),
          SizedBox(height: 6.h),
          CustomTextField(
            hintText: 'Enter Your Address',
            controller: addressController,
          ),
          SizedBox(height: 16.h),

          Text('Apt/Suite', style: _labelStyle()),
          SizedBox(height: 6.h),
          CustomTextField(
            hintText: 'Enter Your Apt/Suit',
            controller: aptController,
          ),
          SizedBox(height: 16.h),

          Text('City*', style: _labelStyle()),
          SizedBox(height: 6.h),
          CustomTextField(
            hintText: 'Enter Your City',
            controller: cityController,
          ),
          SizedBox(height: 16.h),

          Text('State*', style: _labelStyle()),
          SizedBox(height: 6.h),
          CustomTextField(
            hintText: 'Enter Your State',
            controller: stateController,
          ),
          SizedBox(height: 16.h),

          Text('Postal Code*', style: _labelStyle()),
          SizedBox(height: 6.h),
          CustomTextField(
            hintText: 'Enter Your Postal Code',
            controller: postalCodeController,
            keyboardType: TextInputType.number,
          ),


          SizedBox(height: 24.h),

          PrimaryButton(
            text: 'Continue',
            onPressed: () {
              Navigator.pushNamed(context, RouteNames. lemur_addLawnPhotoScreen);
              // Handle form submission
            },
          ),
        ],
      ),
    );
  }

  TextStyle _labelStyle() {
    return TextStyle(
      fontSize: 16.sp,
      fontWeight: FontWeight.w500,
      color: AppColors.textPrimary,
    );
  }
}
