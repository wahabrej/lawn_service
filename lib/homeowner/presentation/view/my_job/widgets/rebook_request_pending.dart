import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lawn_lemur/cors/constants/api_endpoints.dart';
import '../../../../../cors/theme/app_colors.dart';

class RebookRequestPending extends StatelessWidget {
  final String avater;
  final String name;
  final String location;
  final String lawncoverphoto;
  final int? price;
  final String? status;

  const RebookRequestPending({
    super.key,
    required this.avater,
    required this.name,
    required this.location,
    required this.lawncoverphoto,
    this.price,
    this.status,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: AppColors.borderGray),
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image Avatar with error handling
          CircleAvatar(
            radius: 24.r,
            backgroundImage: NetworkImage(
              avater != null
                  ? "${ApiEndpoints.baseUrl}/uploads/images/${avater}"
                  : 'https://via.placeholder.com/150',
            ),
            backgroundColor: Colors.grey[200],
          ),
          SizedBox(width: 12.w),
          // Text Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  location,
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: AppColors.textSecondary,
                  ),
                ),
                if (status != null) ...[
                  SizedBox(height: 4.h),
                  Text(
                    'Status: $status',
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
                if (price != null) ...[
                  SizedBox(height: 4.h),
                  Text(
                    'Price: \$${price}',
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ],
            ),
          ),
          // Dynamic Status Tag
          Container(
            padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
            decoration: BoxDecoration(
              color: const Color(0xFFFFF3E6),
              borderRadius: BorderRadius.circular(20.r),
              border: Border.all(color: const Color(0xFFFFA726)),
            ),
            child: Text(
              'PENDING',
              style: TextStyle(
                color: const Color(0xFFFFA726),
                fontSize: 12.sp,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
