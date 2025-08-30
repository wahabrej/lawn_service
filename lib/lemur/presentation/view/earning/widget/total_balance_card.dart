import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../../viewmodels/total_balance/total_balance_provider.dart';
class TotalBalanceCard extends StatelessWidget {
  const TotalBalanceCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<TotalBalanceViewModel>(
      builder: (context, viewModel, child) {
        return Container(
          width: 0.9.sw,
          padding: EdgeInsets.symmetric(horizontal: 26.w, vertical: 26.h),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8.r),
            color: const Color(0xffFDF0CB),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                "Total Balance",
                style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w500,
                  color: const Color(0xff4A4C56),
                ),
              ),
              SizedBox(height: 8.h),
              if (viewModel.isLoading)
                const CircularProgressIndicator()
              else if (viewModel.error != null)
                Text(
                  viewModel.error!,
                  style: TextStyle(
                    fontSize: 16.sp,
                    color: Colors.red,
                  ),
                )
              else
                Text(
                  "\$${viewModel.balance.toStringAsFixed(2)}",
                  style: TextStyle(
                    fontSize: 32.sp,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xff299C46),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}
