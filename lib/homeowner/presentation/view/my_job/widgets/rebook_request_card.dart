import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lawn_lemur/cors/constants/api_endpoints.dart';
import 'package:provider/provider.dart';
import '../../../../../cors/routes/route_names.dart';
import '../../../../../cors/theme/app_colors.dart';
import '../../../viewmodels/my_job/pending_jobs/my_jobs_provider_home_owner.dart';

class RebookRequestCard extends StatelessWidget {
  final String name;
  final String location;
  final String lawncoverphoto;
  final int? price;
  final String? status;
  final String? workerId;
  final String? serViceId;

  const RebookRequestCard({
    super.key,
    required this.name,
    required this.location,
    required this.lawncoverphoto,
    this.price,
    this.status,
    this.workerId,
    this.serViceId,
  });

  @override
  Widget build(BuildContext context) {
    final acceptRequestProvider = context.watch<MyJobsProviderHomeOwner>();

    return Container(
      padding: EdgeInsets.all(12.w),
      margin: EdgeInsets.only(bottom: 12.h),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: AppColors.borderGray),
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image Avatar
          CircleAvatar(
            radius: 28.r,
            backgroundImage: NetworkImage(
              lawncoverphoto.startsWith('http')
                  ? lawncoverphoto
                  : "${ApiEndpoints.baseUrl}/Uploads/images/$lawncoverphoto",
            ),
            onBackgroundImageError: (_, __) => const Icon(Icons.error),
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
                    style: TextStyle(fontSize: 12.sp, color: Colors.grey),
                  ),
                ],
                if (price != null) ...[
                  SizedBox(height: 4.h),
                  Text(
                    'Price: \$${price.toString()}',
                    style: TextStyle(fontSize: 12.sp, color: Colors.grey),
                  ),
                ],
              ],
            ),
          ),

          // Tag
          GestureDetector(
            onTap: () {
              debugPrint(
                "service id and worker id is $serViceId and $workerId",
              );
              acceptRequestProvider.acceptRequest(serViceId!, workerId!);
              final appointmentId =
                  acceptRequestProvider
                      .appointmentAcceptResponse
                      ?.appointment
                      ?.sId;
              debugPrint(
                "service id and worker id is  and appintment id is $serViceId and $workerId and $appointmentId ",
              );
              if (appointmentId != null) {
                acceptRequestProvider.getSingleAppointmentData(appointmentId);
              } else {
                print("Appointment ID is missing");
                // Optionally set an error message for the UI
              }
              Navigator.pushNamed(context, RouteNames.confirmPayment);
            },
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
              decoration: BoxDecoration(
                color: Color(0xff1877F2),
                borderRadius: BorderRadius.circular(20.r),
                border: Border.all(color: Color(0xff1877F2)),
              ),
              child: Text(
                "Pay Now",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
