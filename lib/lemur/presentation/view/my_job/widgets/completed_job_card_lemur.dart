import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../../../../cors/constants/api_endpoints.dart';
import '../../../../../cors/theme/app_colors.dart';
import '../../../../../homeowner/presentation/view/widgets/primary_button.dart';
import '../../../viewmodels/my_job/confirm_schedule_job/confirm_schedule_jobs_provider.dart';
import '../dialog/feedback_dialog.dart' show FeedbackDialogLemur;

class CompletedJobCardLemur extends StatelessWidget {
  final String avatarUrl;
  final int price;
  final String jobId;
  final String location;
  final String date;
  final String appointmentId;
  final String serviceId;
  final String status;
  final VoidCallback? onCancel;
  final VoidCallback? onViewDetails;

  const CompletedJobCardLemur({
    super.key,
    required this.avatarUrl,
    required this.price,
    required this.jobId,
    required this.location,
    required this.date,
    required this.appointmentId,
    required this.serviceId,
    required this.status,
    this.onCancel,
    this.onViewDetails,
  });

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ConfirmScheduleJobsProvider>(
      context,
      listen: false,
    );

    return Container(
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: AppColors.borderGray),
      ),
      child: Column(
        children: [
          /// Header row: Avatar + job info + date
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
                    /// Location row
                    Row(
                      children: [
                        Text(
                          "Location:",
                          style: TextStyle(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w600,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        SizedBox(width: 4.w),
                        Expanded(
                          child: Text(
                            location,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w600,
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 4.h),

                    /// Job ID
                    Text.rich(
                      TextSpan(
                        text: 'Job ID: ',
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textPrimary,
                        ),
                        children: [
                          TextSpan(
                            text: jobId,
                            style: TextStyle(
                              color: AppColors.textPrimary,
                              fontWeight: FontWeight.w300,
                              fontSize: 14.sp,
                            ),
                          ),
                        ],
                      ),
                    ),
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
                              color: AppColors.textPrimary,
                              fontWeight: FontWeight.w300,
                              fontSize: 14.sp,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Text.rich(
                      TextSpan(
                        text: 'Status: ',
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textPrimary,
                        ),
                        children: [
                          TextSpan(
                            text: status,
                            style: TextStyle(
                              color: AppColors.textPrimary,
                              fontWeight: FontWeight.w300,
                              fontSize: 14.sp,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              /// Date
              // Text(
              //   date,
              //   style: TextStyle(
              //     fontSize: 14.sp,
              //     fontWeight: FontWeight.w400,
              //     color: AppColors.textGraySecondary,
              //   ),
              // ),
            ],
          ),

          SizedBox(height: 12.h),

          /// Action buttons
          Row(
            children: [
              Expanded(
                child: SizedBox(
                  height: 44.h,
                  child: PrimaryButton(
                    text: 'Give Review',
                    onPressed: () {
                      showDialog(
                        context: context,
                        builder:
                            (_) => FeedbackDialogLemur(
                              appointmentId: appointmentId,
                              onSubmit: (rating, feedback) {
                                debugPrint(
                                  'Rating: $rating, Feedback: $feedback',
                                );
                              },
                            ),
                      );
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
