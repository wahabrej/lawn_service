import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lawn_lemur/cors/routes/route_names.dart';

class BankInfoScreen extends StatelessWidget {
  const BankInfoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> payouts = [
      {'image': 'assets/images/bank_1.png', 'name': 'Bank'},
    //  {'image': 'assets/images/master.png', 'name': 'Card'},
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        centerTitle: true,
        elevation: 0,
        title: Text(
          'Add Payment',
          style: TextStyle(
            color: const Color(0xff070707),
            fontWeight: FontWeight.w600,
            fontSize: 18.sp,
          ),
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 16.h),
          Expanded(
            child: ListView.builder(
              itemCount: payouts.length,
              itemBuilder: (context, index) {
                final payout = payouts[index];
                return Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 16.w,
                    vertical: 8.h,
                  ),
                  child: GestureDetector(
                    onTap: () {
                      if (payout['name'] == 'Bank') {
                        Navigator.pushNamed(
                          context,
                          RouteNames.ownerCardInfoScreen,
                        );
                      } else {
                        Navigator.pushNamed(
                          context,
                          RouteNames.ownerBankInfoScreen,
                        );
                      }
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12.r),
                        border: Border.all(color: Colors.grey.shade300),
                      ),
                      child: ListTile(
                        contentPadding: EdgeInsets.symmetric(horizontal: 12.w),
                        leading: Image.asset(
                          payout['image'],
                          width: 32.w,
                          height: 32.h,
                          fit: BoxFit.contain,
                        ),
                        title: Text(
                          payout['name'],
                          style: TextStyle(
                            fontSize: 15.sp,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        trailing: Icon(
                          Icons.arrow_forward_ios_rounded,
                          size: 16.w,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
