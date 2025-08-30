import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../cors/routes/route_names.dart';
import '../../../../../cors/theme/app_colors.dart';
import '../../widgets/custom_text_field.dart';
import '../../widgets/primary_button.dart';

class AddBioInputField extends StatelessWidget {
  final TextEditingController addressController = TextEditingController();
  final TextEditingController aptController = TextEditingController();
  final TextEditingController cityController = TextEditingController();
  final TextEditingController stateController = TextEditingController();
  final TextEditingController postalCodeController = TextEditingController();
  AddBioInputField({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(20.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Text(
              'Add Bio Details',
              style: TextStyle(fontSize: 24.sp, fontWeight: FontWeight.w600),
            ),
          ),
          SizedBox(height: 20.h),

          Text('Name**', style: _labelStyle()),
          SizedBox(height: 6.h),
          CustomTextField(
            hintText: 'Enter Your Name',
            controller: addressController,
          ),
          SizedBox(height: 16.h),

          Text('Bio*', style: _labelStyle()),
          SizedBox(height: 6.h),
          CustomTextField(
            hintText: 'Write your self',
            maxLines: 4,

            controller: aptController,
          ),
          SizedBox(height: 16.h),


          SizedBox(height: 24.h),

          PrimaryButton(
            text: 'Continue',
            onPressed: () {
              Navigator.pushNamed(context, RouteNames.lemur_addressInputScreen );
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
