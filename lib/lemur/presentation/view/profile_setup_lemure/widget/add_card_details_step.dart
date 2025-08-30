import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../../viewmodels/profile_setup/multi_step_provider.dart';

class AddCardDetailsStep extends StatelessWidget {
  final TextEditingController _cardNumberController = TextEditingController();
  final TextEditingController _expiryDateController = TextEditingController();
  final TextEditingController _cvvController = TextEditingController();

  AddCardDetailsStep({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<MultiStepProvider>(context);
    _cardNumberController.text = provider.cardNumber;
    _expiryDateController.text = provider.expiryDate;
    _cvvController.text = provider.cvv;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Add Card Details',
            style: TextStyle(
              fontSize: 20.sp,
              fontWeight: FontWeight.w600,
              color: const Color(0xff070707),
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 20.h),
          TextField(
            controller: _cardNumberController,
            decoration: InputDecoration(
              labelText: 'Card Number*',
              hintText: 'Enter Card Number',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8.r),
                borderSide: const BorderSide(color: Color(0xffE9E9EA)),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8.r),
                borderSide: const BorderSide(color: Color(0xffE9E9EA)),
              ),
            ),
            keyboardType: TextInputType.number,
            onChanged: (value) => provider.setCardNumber(value),
          ),
          SizedBox(height: 16.h),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _expiryDateController,
                  decoration: InputDecoration(
                    labelText: 'Expiry Date*',
                    hintText: 'MM/YY',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8.r),
                      borderSide: const BorderSide(color: Color(0xffE9E9EA)),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8.r),
                      borderSide: const BorderSide(color: Color(0xffE9E9EA)),
                    ),
                  ),
                  keyboardType: TextInputType.datetime,
                  onChanged: (value) => provider.setExpiryDate(value),
                ),
              ),
              SizedBox(width: 16.w),
              Expanded(
                child: TextField(
                  controller: _cvvController,
                  decoration: InputDecoration(
                    labelText: 'CVV*',
                    hintText: 'Enter CVV',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8.r),
                      borderSide: const BorderSide(color: Color(0xffE9E9EA)),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8.r),
                      borderSide: const BorderSide(color: Color(0xffE9E9EA)),
                    ),
                  ),
                  keyboardType: TextInputType.number,
                  onChanged: (value) => provider.setCvv(value),
                ),
              ),
            ],
          ),
          const Spacer(),
          // Center(
          //   child: Text(
          //     'Add Card',
          //     style: TextStyle(
          //       fontSize: 14.sp,
          //       color: const Color(0xff777980),
          //     ),
          //   ),
          // ),
        ],
      ),
    );
  }
}