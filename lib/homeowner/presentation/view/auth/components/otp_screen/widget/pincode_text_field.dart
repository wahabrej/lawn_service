import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

import '../../../../../../../cors/theme/app_colors.dart';

class PincodeTextField extends StatelessWidget {
  final Function(String) onCompleted; // Added callback to pass OTP value

  const PincodeTextField({super.key, required this.onCompleted}); // Accept callback

  @override
  Widget build(BuildContext context) {
    final otpController = TextEditingController();

    const borderColor = Color(0xffE9E9EA);

    return PinCodeTextField(
      appContext: context,
      length: 6,
      obscureText: false,
      controller: otpController,
      animationDuration: const Duration(milliseconds: 200),
      backgroundColor: Colors.transparent,
      enableActiveFill: true,

      pinTheme: PinTheme(
        shape: PinCodeFieldShape.box,
        borderRadius: BorderRadius.circular(8.r),
        fieldHeight: 48.h,
        fieldWidth: 54.w,
        activeBorderWidth: 1,
        selectedBorderWidth: 1.4,
        inactiveBorderWidth: 1,
        activeColor: AppColors.buttonColor,
        inactiveColor: borderColor,
        selectedColor: Colors.grey,
        activeFillColor: Colors.white,
        selectedFillColor: Colors.white,
        inactiveFillColor: Colors.white,
      ),

      textStyle: TextStyle(
        color: AppColors.textPrimary,
        fontSize: 18.sp,
        fontWeight: FontWeight.w600,
      ),

      onChanged: (value) {
        // Call onCompleted when the value changes
        if (value.length == 6) { // Assuming a 4-digit OTP
          onCompleted(value); // Pass OTP to the parent widget
        }
      },
    );
  }
}
