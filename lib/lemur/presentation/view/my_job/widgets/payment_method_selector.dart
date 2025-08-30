import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import '../../../../../cors/theme/app_colors.dart';
import '../../../viewmodels/my_job/payment_method_provider.dart';

class PaymentMethodSelector extends StatelessWidget {
  final List<PaymentMethod> methods;

  const PaymentMethodSelector({
    super.key,
    required this.methods,
  });

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<PaymentMethodProvider>(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Select payment Method",
          style: TextStyle(
            fontSize: 18.sp,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
        SizedBox(height: 12.h),
        ...methods.map((method) {
          final isSelected = provider.selectedId == method.id;

          return GestureDetector(
            onTap: () => provider.selectMethod(method.id),
            child: Container(
              margin: EdgeInsets.only(bottom: 10.h),
              padding: EdgeInsets.all(12.w),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(12.r),
                border: Border.all(
                  color:
                  isSelected ? AppColors.textBlue : AppColors.borderGray,
                  width: 1.5,
                ),
              ),
              child: Row(
                children: [
                  Image.asset(
                    method.logoPath,
                    width: 32.w,
                    height: 32.h,
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "**** **** **** ${method.cardNumber}",
                          style: TextStyle(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w500,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        SizedBox(height: 2.h),
                        Text(
                          "Expires : ${method.expiry}",
                          style: TextStyle(
                            fontSize: 14.sp,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        }).toList(),
      ],
    );
  }
}
