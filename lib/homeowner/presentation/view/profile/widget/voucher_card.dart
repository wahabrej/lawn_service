import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../cors/routes/route_names.dart';

class VoucherCard extends StatelessWidget {
  const VoucherCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        buildCard(
          iconPath: 'assets/icons/voucher.png',
          label: 'Voucher',
          ontap: () {
            Navigator.pushNamed(context, RouteNames.voucherScreen);
          },
        ),
        SizedBox(width: 12.w),
        buildCard(
          iconPath: 'assets/icons/review.png',
          label: 'Review',
          ontap: () {

            Navigator.pushNamed(context, RouteNames.reviewScreen);

          },
        ),
        SizedBox(width: 12.w),
//         buildCard(
//           iconPath: 'assets/icons/favorite.png',
//           label: 'Favorite',
//           ontap: () {
// Navigator.pushNamed(context, RouteNames.favoriteLemurScreen) ;         },
//         ),
      ],
    );
  }

  Widget buildCard({
    required String iconPath,
    required String label,
    required Function() ontap,
  }) {
    return Expanded(
      child: SizedBox(
        height: 77.h,
        child: GestureDetector(
          onTap: ontap,
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(color: const Color(0xffF8F8F8)),
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  iconPath,
                  height: 28.h,
                  width: 28.w,
                  color: const Color(0xff299C46),
                ),
                SizedBox(height: 6.h),
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 13.sp,
                    fontWeight: FontWeight.w500,
                    color: const Color(0xff777980),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
