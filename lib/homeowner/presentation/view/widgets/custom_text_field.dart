import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomTextField extends StatelessWidget {
  final String hintText;
  final TextEditingController? controller;
  final bool obscureText;
  final TextInputType keyboardType;
  final String? suffixicon; // Optional: For using images as icons
  final int? maxLines;
  final IconButton? suffixIcon; // Optional: For using IconButton (show/hide password)

  const CustomTextField({
    super.key,
    this.hintText = '',
    this.controller,
    this.obscureText = false,
    this.keyboardType = TextInputType.text,
    this.suffixicon,
    this.maxLines,
    this.suffixIcon,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: TextField(
        maxLines: maxLines ?? (obscureText ? 1 : null), // Handle maxLines
        controller: controller,
        obscureText: obscureText,
        keyboardType: keyboardType,
        style: TextStyle(fontSize: 16.sp),
        decoration: InputDecoration(
          contentPadding: EdgeInsets.symmetric(
            horizontal: 16.w,
            vertical: 14.h,
          ),
          hintText: hintText,
          hintStyle: TextStyle(color: Colors.grey.shade500),
          filled: true,
          fillColor: Colors.transparent,
          suffixIcon: suffixicon != null
              ? Padding(
            padding: EdgeInsets.all(12.w),
            child: Image.asset(suffixicon!, height: 24, width: 24),
          )
              : suffixIcon, // Use suffixIcon (IconButton) if provided

          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8.r),
            borderSide: const BorderSide(color: Color(0xffE9E9EA), width: 1),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8.r),
            borderSide: const BorderSide(color: Color(0xffE9E9EA), width: 1),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8.r),
            borderSide: const BorderSide(color: Color(0xffE9E9EA), width: 1),
          ),
        ),
      ),
    );
  }
}
