import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import '../../../../../cors/constants/api_endpoints.dart';
import '../../../../../cors/theme/app_colors.dart';
import '../../../viewmodels/my_job/confirm_schedule_job/confirm_schedule_jobs_provider.dart';
import '../dialog/feedback_dialog.dart'
    show FeedbackDialog, FeedbackDialogLemur;

class CancelledJobCardLemur extends StatelessWidget {
  final String avatarUrl;
  final int price;
  final String status;
  final String jobId;
  final String location;
  final String date;
  final String appointmentId; // ✅ Add this line
  final VoidCallback? onCancel;
  final VoidCallback? onViewDetails;

  const CancelledJobCardLemur({
    super.key,
    required this.avatarUrl,
    required this.price,
    required this.status,
    required this.jobId,
    required this.location,
    required this.date,
    required this.appointmentId,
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
                    Text.rich(
                      TextSpan(
                        text: 'Job ID: ',
                        style: TextStyle(
                          fontSize: 13.sp,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textPrimary,
                        ),
                        children: [
                          TextSpan(
                            text: jobId,
                            style: TextStyle(
                              fontSize: 16.sp,
                              color: AppColors.textPrimary,
                              fontWeight: FontWeight.w300,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 4.h),
                    Text.rich(
                      TextSpan(
                        text: 'Location: ',
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textPrimary,
                        ),
                        children: [
                          TextSpan(
                            text: location,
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

          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                decoration: BoxDecoration(
                  color: Colors.redAccent[100],
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Text(
                  'Already Cancelled',
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              SizedBox(width: 12.w),
              // Expanded(
              //   child: SizedBox(
              //     height: 44.h,
              //     child: PrimaryButton(
              //       text: 'Give Review',
              //       onPressed: () {
              //         showDialog(
              //           context: context,
              //           builder: (_) => FeedbackDialogLemur(
              //             appointmentId: appointmentId,
              //             onSubmit: (rating, feedback) {
              //               debugPrint('Rating: $rating, Feedback: $feedback');
              //             },
              //           ),
              //         );
              //       },
              //     ),
              //   ),
              // ),
            ],
          ),
        ],
      ),
    );
  }
}
