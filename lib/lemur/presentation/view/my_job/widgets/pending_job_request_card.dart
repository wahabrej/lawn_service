import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../cors/constants/api_endpoints.dart';
import '../../../../../cors/theme/app_colors.dart';
import '../../../../domain/entities/my_jobs/job_request.dart';

class PendingJobRequestCard extends StatelessWidget {
  final JobRequest request;

  const PendingJobRequestCard({super.key, required this.request});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 8.h),
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.borderGray),
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 24.r,
                backgroundImage: NetworkImage(
                  "${ApiEndpoints.baseUrl}/uploads/images/${request.avatarUrl}",
                ),
                backgroundColor: Colors.grey[200],
              ),
              SizedBox(width: 14.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Service ID : ${request.jobId ?? 'N/A'}",
                      style: TextStyle(
                        fontSize: 14.sp,
                        color: AppColors.textGraySecondary,
                      ),
                    ),
                    Text(
                      "Location : ${request.location ?? "N/A"} ",
                      style: TextStyle(
                        fontSize: 14.sp,
                        color: AppColors.textGraySecondary,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    Text(
                      "Price : ${request.price ?? "0"} ",
                      style: TextStyle(
                        fontSize: 14.sp,
                        color: AppColors.textGraySecondary,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          SizedBox(height: 16.h),

          // Uncomment this block to enable buttons
        ],
      ),
    );
  }
}
