import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import '../../../../../cors/constants/api_endpoints.dart';
import '../../../../../cors/theme/app_colors.dart';
import '../../../../domain/entities/my_jobs/job_request.dart';
import '../../../model/lemur_all_pending_rebook_model.dart' as lemur;
import '../../../viewmodels/my_job/pending_jobs/lemur_pending_all_rebook_request_provider.dart';

class RebookRequestsSection extends StatelessWidget {
  final lemur.Service service;

  const RebookRequestsSection({super.key, required this.service});

  @override
  Widget build(BuildContext context) {
    final lemurPendingAllRebookRequestProvider =
        Provider.of<LemurPendingAllRebookRequestProvider>(context);
    final request = JobRequest(
      avatarUrl:
          service.serviceId?.lawncoverphoto ?? 'https://example.com/avatar.png',
      serViceId: service.serviceId?.sId ?? 'Unknown',
      location: service.serviceId?.address ?? 'Unknown',
      jobId: service.sId ?? '',
      price: service.price.toString() ?? 'Unknown',
    );

    return Container(
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: AppColors.white,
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
              SizedBox(width: 12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Service Id: ${request.serViceId}",
                      style: TextStyle(
                        fontSize: 16.sp,
                        color: AppColors.textSecondary,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      "Location : ${request.location ?? "N/A"} ",
                      style: TextStyle(
                        fontSize: 16.sp,
                        color: AppColors.textSecondary,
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
              // Text(
              //   "Job ID: #${request.jobId}",
              //   style: TextStyle(
              //     fontSize: 14.sp,
              //     color: AppColors.textGraySecondary,
              //   ),
              // ),
            ],
          ),
          SizedBox(height: 12.h),
          Row(
            children: [
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    lemurPendingAllRebookRequestProvider
                        .lemurRebookAcceptRequest(service.sId!);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.redAccent,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                    padding: EdgeInsets.symmetric(vertical: 10.h),
                  ),
                  child: Text(
                    'Reject',
                    style: TextStyle(
                      color: AppColors.white,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    lemurPendingAllRebookRequestProvider
                        .lemurRebookAcceptRequest(service.sId!);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.buttonColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                    padding: EdgeInsets.symmetric(vertical: 10.h),
                  ),
                  child: Text(
                    'Accept',
                    style: TextStyle(
                      color: AppColors.white,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w500,
                    ),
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
