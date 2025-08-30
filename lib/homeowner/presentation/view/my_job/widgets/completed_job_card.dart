import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:lawn_lemur/homeowner/presentation/view/my_job/dialog/feedback_dialog.dart';
import 'package:provider/provider.dart';
import '../../../../../cors/routes/route_names.dart';
import '../../../../../cors/theme/app_colors.dart';
import '../../../../data/model/my_jobs/progress_job_response.dart';
import '../../../viewmodels/refund/refund_request_provider.dart';

class CompletedJobCard extends StatelessWidget {
  final String avatarUrl;
  final String name;
  final String location;
  final String jobId;
  final String workerId;
  final List<Progress> progressList;
  final String status;

  const CompletedJobCard({
    super.key,
    required this.avatarUrl,
    required this.name,
    required this.location,
    required this.jobId,
    required this.workerId,
    required this.progressList,
    required this.status,
  });

  @override
  Widget build(BuildContext context) {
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
                  "Location : ${location ?? "N/A"} ",
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 16.sp,
                    color: AppColors.textGraySecondary,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                Text(
                  "Status : ${status ?? "N/A"} ",
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 16.sp,
                    color: AppColors.textGraySecondary,
                    fontWeight: FontWeight.w400,
                  ),
                ),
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
                        showDialog(
                          context: context,
                          builder:
                              (_) => FeedbackDialog(
                                appointmentId: jobId,
                                workerId: workerId,
                                onSubmit: (rating, feedback) {
                                  debugPrint(
                                    'Rating: $rating, Feedback: $feedback',
                                  );
                                },
                              ),
                        );
                      },
                      child: Text(
                        "Review",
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
                        debugPrint("job id: $jobId, worker id: $workerId");
                        context.read<RefundRequestProvider>().setJobId(jobId);
                        Navigator.pushNamed(
                          context,
                          RouteNames.lemur_rebook_service,
                          arguments: {
                            'workerId': workerId,
                          }, // Pass workerId as an argument
                        );
                      },
                      child: Text(
                        "Rebook",
                        style: TextStyle(color: Colors.white, fontSize: 12.sp),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          SizedBox(width: 8.w),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [SizedBox(height: 6.h)],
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
