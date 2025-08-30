import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../../../../../cors/routes/route_names.dart';
import '../../../../../cors/theme/app_colors.dart';
import '../../../../data/model/my_jobs/progress_job_response.dart';
import '../../../viewmodels/my_job/progress_job_viewmodel.dart';
import '../../../viewmodels/refund/refund_request_provider.dart';
import '../dialog/track_progress_dialog.dart';

class InProgressJobCard extends StatelessWidget {
  final String avatarUrl;
  final String name;
  final String location;
  final String jobId; // Assuming jobId is sId
  final List<Progress> progressList;

  const InProgressJobCard({
    super.key,
    required this.avatarUrl,
    required this.name,
    required this.location,
    required this.jobId,
    required this.progressList,
  });

  @override
  Widget build(BuildContext context) {
    debugPrint("InProgressJobCard avaterUrl: $avatarUrl");
    return Container(
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: const Color(0xFFEAEAEA)),
      ),
      child: Row(
        children: [
          CircleAvatar(radius: 24.r, backgroundImage: NetworkImage(avatarUrl)),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
                SizedBox(height: 2.h),
                Text(
                  location,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 16.sp,
                    color: AppColors.textGraySecondary,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: 8.w),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              SizedBox(height: 6.h),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: AppColors.borderColor),
                      padding: EdgeInsets.symmetric(
                        horizontal: 20.w,
                        vertical: 6.h,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8.r),
                      ),
                    ),
                    onPressed: () {
                      // Store sId in the provider when the Track button is clicked
                      context.read<ProgressJobProvider>().setJobId(jobId);
                      context.read<RefundRequestProvider>().setJobId(jobId);

                      // Check if progressList is empty or null
                      if (progressList.isEmpty || progressList == null) {
                        showDialog(
                          context: context,
                          builder: (_) => Dialog(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12.r),
                            ),
                            backgroundColor: Colors.white,
                            child: Container(
                              padding: EdgeInsets.all(16.w),
                              width: 300.w,
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    'Job Status',
                                    style: TextStyle(
                                      fontSize: 18.sp,
                                      fontWeight: FontWeight.w600,
                                      color: AppColors.textPrimary,
                                    ),
                                  ),
                                  SizedBox(height: 16.h),
                                  Text(
                                    'The job is not started yet.',
                                    style: TextStyle(
                                      fontSize: 16.sp,
                                      color: AppColors.textGraySecondary,
                                      fontWeight: FontWeight.w400,
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                  SizedBox(height: 24.h),
                                  ElevatedButton(
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: const Color(0xFF299C46),
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 20.w,
                                        vertical: 10.h,
                                      ),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(8.r),
                                      ),
                                    ),
                                    onPressed: () => Navigator.pop(context),
                                    child: Text(
                                      'OK',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 14.sp,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      } else {
                        showDialog(
                          context: context,
                          builder: (_) => TrackProgressDialog(
                            progress: progressList.length,
                            steps: progressList.asMap().entries.map((entry) {
                              final step = entry.value;
                              return ProgressStep(
                                time: _formatTime(step.timestamp),
                                stepNumber: "Step ${entry.key + 1}:",
                                title: step.stage ?? 'Unknown Stage',
                              );
                            }).toList(),
                          ),
                        );
                      }
                    },
                    child: Text(
                      "Track",
                      style: TextStyle(
                        color: const Color(0xFF299C46),
                        fontSize: 12.sp,
                      ),
                    ),
                  ),
                  SizedBox(width: 8.w),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF299C46),
                      padding: EdgeInsets.symmetric(
                        horizontal: 20.w,
                        vertical: 6.h,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8.r),
                      ),
                    ),
                    onPressed: () {
                      debugPrint("job id: $jobId");

                      // Fix: Use context.read for accessing the provider and setting jobId
                      context.read<RefundRequestProvider>().setJobId(jobId);

                      // Navigate to refund screen
                      Navigator.pushNamed(context, RouteNames.refundScreen);
                    },
                    child: Text(
                      "Refund",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 12.sp,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  String _formatTime(String? timestamp) {
    if (timestamp == null) return 'Time not available';
    try {
      final dateTime = DateTime.parse(timestamp).toLocal();
      return DateFormat.jm().format(dateTime);
    } catch (_) {
      return 'Invalid time';
    }
  }
}