import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../../cors/theme/app_colors.dart';

class WithdrawCard extends StatelessWidget {
  const WithdrawCard({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> payouts = [
      {
        'image': 'assets/images/master.png',
        'expires': '12/25',
        'number': "**** **** **** 3423",
      },
      {
        'image': 'assets/icons/google.png',
        'expires': '14/27',
        'number': "**** **** **** 543",
      },
      {
        'image': 'assets/icons/apple.png',
        'expires': '13/34',
        'number': "**** **** **** 343",
      },
    ];

    return ListView.builder(
      itemCount: payouts.length,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemBuilder: (context, index) {
        final payout = payouts[index];
        return Container(
          margin: EdgeInsets.only(bottom: 12.h),
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
          decoration: BoxDecoration(
            color: Colors.transparent,
            borderRadius: BorderRadius.circular(8.r),
            border: Border.all(color: AppColors.borderGray),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Image.asset(payout['image']),
              SizedBox(width: 17.w),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "${payout['number']}",
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w400,
                      color: Color(0xff1D1F2C),
                    ),
                  ),
                  Text(
                    "Expire : ${payout['expires']}",
                    style: TextStyle(
                      fontSize: 14.sp,
                      color: Color(0xff5D5E63),
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}
