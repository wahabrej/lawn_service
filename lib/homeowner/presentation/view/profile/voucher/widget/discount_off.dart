import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../lemur/presentation/model/all_promocode_model.dart';

class DiscountOff extends StatelessWidget {
  final Promocodes promo; // Pass the promo data dynamically

  const DiscountOff({super.key, required this.promo});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16.r),
        color: Color(0xffFDF0CB),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                promo.title ?? 'No Title',
                style: TextStyle(
                  color: Color(0xff070707),
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                promo.description ?? 'No Description',
                style: TextStyle(
                  color: Color(0xff4A4C56),
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w400,
                ),
              ),
              SizedBox(height: 18.h),
              Row(
                children: [
                  Container(
                    height: 30.h,
                    padding: EdgeInsets.symmetric(horizontal: 6, vertical: 4.h),
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(50.r),
                      border: Border.all(color: Colors.red),
                    ),
                    child: Row(
                      children: [
                        Text(
                          "Code",
                          style: TextStyle(color: Color(0xffFFFFFF)),
                        ),
                        SizedBox(width: 6.w),
                        Container(
                          height: 50.h,
                          width: 2,
                          color: Color(0xffFFFFFF),
                        ),
                        SizedBox(width: 6.w),
                        Text(
                          promo.code ?? 'N/A',
                          style: TextStyle(color: Color(0xffFFFFFF)),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(width: 6.w),
                ],
              ),
              RichText(
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: "Expires on: ",
                      style: TextStyle(
                        color: Color(0xff4A4C56),
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    TextSpan(
                      text: promo.expiryDate ?? 'N/A',
                      style: TextStyle(
                        fontSize: 14.sp,
                        color: Color(0xff4A4C56),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          Image.asset('assets/images/10%.png', height: 70, width: 70),
        ],
      ),
    );
  }
}
