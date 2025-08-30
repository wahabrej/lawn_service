// schedule_job_card.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../cors/constants/api_endpoints.dart';
import '../../../../../cors/theme/app_colors.dart';
import '../../../../../homeowner/presentation/view/widgets/primary_button.dart';
import '../../../viewmodels/my_job/confirm_schedule_job/confirm_schedule_jobs_provider.dart';
import '../../../viewmodels/my_job/lemur_single_job_detail_screen_provider.dart';
import '../../../../../cors/routes/route_names.dart';
import 'package:provider/provider.dart';

class ScheduleJobCard extends StatelessWidget {
  final String avatarUrl;
  final int price;
  final String workerId;
  final String appointmentId;
  final String serviceId;
  final String date;
  final String userID;
  final VoidCallback? onCancel;
  final VoidCallback? onViewDetails;
  final String address;

  const ScheduleJobCard({
    super.key,
    required this.avatarUrl,
    required this.price,
    required this.workerId,
    required this.appointmentId,
    required this.serviceId,
    required this.date,
    required this.userID,
    this.onCancel,
    this.onViewDetails,
    required this.address,
  });

  @override
  Widget build(BuildContext context) {
    final lemurSingleJobDetailScreenProvider =
        Provider.of<LemurSingleJobDetailScreenProvider>(context, listen: false);

    return Container(
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: AppColors.borderGray),
      ),
      child: Column(
        children: [
          /// Header row: avatar + info
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(
                radius: 24.r,
                backgroundImage: NetworkImage(
                 avatarUrl != null
                      ? "${ApiEndpoints.baseUrl}/uploads/images/${avatarUrl}"
                      : 'https://via.placeholder.com/150',
                ),
                backgroundColor: Colors.grey[200],
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          "Location:",
                          style: TextStyle(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w500,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        SizedBox(width: 4.w),
                        Expanded(
                          child: Text(
                            address,
                            style: TextStyle(
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w600,
                              color: AppColors.textSecondary,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 4.h),
                    Text.rich(
                      TextSpan(
                        text: 'Appointment ID: ',
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textPrimary,
                        ),
                        children: [
                          TextSpan(
                            text: appointmentId,
                            style: TextStyle(
                              fontWeight: FontWeight.w500,
                              color: AppColors.textPrimary,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 4.h),
                    Text.rich(
                      TextSpan(
                        text: 'Service ID: ',
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textPrimary,
                        ),
                        children: [
                          TextSpan(
                            text: serviceId,
                            style: TextStyle(
                              fontWeight: FontWeight.w500,
                              color: AppColors.textPrimary,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 4.h),
                    Text.rich(
                      TextSpan(
                        text: 'Price: ',
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textPrimary,
                        ),
                        children: [
                          TextSpan(
                            text: price.toString(),
                            style: TextStyle(
                              fontWeight: FontWeight.w500,
                              color: AppColors.textPrimary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          SizedBox(height: 12.h),

          /// Action buttons
          Row(
            children: [
              SizedBox(width: 12.w),
              Expanded(
                child: SizedBox(
                  height: 44.h,
                  child: PrimaryButton(
                    text: 'View Details',
                    onPressed: () {
                      if (serviceId.isEmpty || userID.isEmpty) return;

                      lemurSingleJobDetailScreenProvider.singleJobDetail(
                        serviceId,
                      );

                      Navigator.pushNamed(
                        context,
                        RouteNames.jobsDetailsLemurScreen,
                        arguments: {
                          'serviceId': serviceId,
                          'appointmentId': appointmentId,
                        },
                      );

                      onViewDetails?.call();
                    },
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
