import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../../viewmodels/profile_setup/multi_step_provider.dart';

class AddAddressStep extends StatelessWidget {
  final TextEditingController _addressController = TextEditingController();
  final TextEditingController _aptSuiteController = TextEditingController();
  final TextEditingController _cityController = TextEditingController();
  final TextEditingController _stateController = TextEditingController();
  final TextEditingController _postalCodeController = TextEditingController();

  AddAddressStep({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<MultiStepProvider>(context);
    _addressController.text = provider.address;
    _aptSuiteController.text = provider.aptSuite;
    _cityController.text = provider.city;
    _stateController.text = provider.state;
    _postalCodeController.text = provider.postalCode;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Add Address',
            style: TextStyle(
              fontSize: 20.sp,
              fontWeight: FontWeight.w600,
              color: const Color(0xff070707),
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 20.h),
          TextField(
            controller: _addressController,
            decoration: InputDecoration(
              labelText: 'Address*',
              hintText: 'Enter Your Address',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8.r),
                borderSide: const BorderSide(color: Color(0xffE9E9EA)),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8.r),
                borderSide: const BorderSide(color: Color(0xffE9E9EA)),
              ),
            ),
            onChanged: (value) => provider.setAddress(value),
          ),
          SizedBox(height: 16.h),
          TextField(
            controller: _aptSuiteController,
            decoration: InputDecoration(
              labelText: 'Apt/Suite',
              hintText: 'Enter Your Apt/Suite',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8.r),
                borderSide: const BorderSide(color: Color(0xffE9E9EA)),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8.r),
                borderSide: const BorderSide(color: Color(0xffE9E9EA)),
              ),
            ),
            onChanged: (value) => provider.setAptSuite(value),
          ),
          SizedBox(height: 16.h),
          TextField(
            controller: _cityController,
            decoration: InputDecoration(
              labelText: 'City*',
              hintText: 'Enter Your City',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8.r),
                borderSide: const BorderSide(color: Color(0xffE9E9EA)),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8.r),
                borderSide: const BorderSide(color: Color(0xffE9E9EA)),
              ),
            ),
            onChanged: (value) => provider.setCity(value),
          ),
          SizedBox(height: 16.h),
          TextField(
            controller: _stateController,
            decoration: InputDecoration(
              labelText: 'State*',
              hintText: 'Enter Your State',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8.r),
                borderSide: const BorderSide(color: Color(0xffE9E9EA)),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8.r),
                borderSide: const BorderSide(color: Color(0xffE9E9EA)),
              ),
            ),
            onChanged: (value) => provider.setState(value),
          ),
          SizedBox(height: 16.h),
          TextField(
            controller: _postalCodeController,
            decoration: InputDecoration(
              labelText: 'Postal Code*',
              hintText: 'Enter Your Postal Code',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8.r),
                borderSide: const BorderSide(color: Color(0xffE9E9EA)),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8.r),
                borderSide: const BorderSide(color: Color(0xffE9E9EA)),
              ),
            ),
            onChanged: (value) => provider.setPostalCode(value),
          ),
          const Spacer(),
        ],
      ),
    );
  }
}