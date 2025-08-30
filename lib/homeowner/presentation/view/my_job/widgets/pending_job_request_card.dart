import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import '../../../../../cors/constants/api_endpoints.dart';
import '../../../../../cors/routes/route_names.dart';
import '../../../../../cors/theme/app_colors.dart';
import '../../../model/all_pending_request_model.dart';
import '../../../viewmodels/my_job/pending_jobs/my_jobs_provider_home_owner.dart';

class PendingJobRequestCard extends StatelessWidget {
  final Data data;

  const PendingJobRequestCard({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    final acceptRequestProvider = context.watch<MyJobsProviderHomeOwner>();
    debugPrint(
      'end point ${ApiEndpoints.baseUrl}/uploads/images/${data.avatar}',
    );

    debugPrint("THe address is ${data.userAddress}");

    return Container(
      margin: EdgeInsets.only(bottom: 1.h),
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.borderGray),
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipOval(
                child: Image.network(
                  '${ApiEndpoints.baseUrl}/uploads/images/${data.avatar}',
                  height: 50.h,
                  width: 50.w,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    // Show default local image on error
                    return Image.asset(
                      'assets/images/no_image.png',
                      height: 50.h,
                      width: 50.w,
                      fit: BoxFit.cover,
                    );
                  },
                ),
              ),

              SizedBox(width: 10.w),
              Transform.translate(
                offset: const Offset(0, 10),
                child: Text(
                  textAlign: TextAlign.start,
                  "${data.userName ?? ''}",
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),

          Text("Address : ${data.userAddress}" ?? ""),
          Text("Service Id :${data.serviceId}" ?? ""),
          Text("Service Price : ${data.servicePrice}" ?? ""),
          Text("Service Status : ${data.status}" ?? ""),

          SizedBox(height: 12.h),
          Row(
            children: [
              // Expanded(
              //   child: OutlinedButton(
              //     style: OutlinedButton.styleFrom(
              //       side: const BorderSide(color: Colors.red),
              //       padding: EdgeInsets.symmetric(vertical: 10.h),
              //       shape: RoundedRectangleBorder(
              //         borderRadius: BorderRadius.circular(8.r),
              //       ),
              //     ),
              //     onPressed: () {
              //       // Add reject logic here
              //     },
              //     child: Text(
              //       "Reject",
              //       style: const TextStyle(fontSize: 14, color: Colors.red),
              //     ),
              //   ),
              // ),
              SizedBox(width: 10.w),
              Expanded(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.buttonColor,
                    padding: EdgeInsets.symmetric(vertical: 10.h),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                  ),
                  onPressed: () async {
                    Navigator.pushNamed(context, RouteNames.confirmPayment);

                    // Check if serviceId and userId are valid
                    if (data.serviceId != null && data.userId != null) {
                      await acceptRequestProvider.acceptRequest(
                        data.serviceId!,
                        data.userId!,
                      );

                      // Ensure appointment ID exists before proceeding
                      final appointmentId =
                          acceptRequestProvider
                              .appointmentAcceptResponse
                              ?.appointment
                              ?.sId;
                      print("Appointment ID is $appointmentId");

                      if (appointmentId != null) {
                        await acceptRequestProvider.getSingleAppointmentData(
                          appointmentId,
                        );
                        // Navigate to confirm payment screen
                      } else {
                        // Handle missing appointment ID
                        print("Appointment ID is missing");
                        // Optionally show a snackbar or alert for the missing ID
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text("Appointment ID is missing"),
                            backgroundColor: Colors.red,
                          ),
                        );
                      }
                    } else {
                      print("Service ID or User ID is missing");
                    }
                  },
                  child:
                      acceptRequestProvider.isLoading
                          ? const CircularProgressIndicator(
                            color: AppColors.white,
                          )
                          : Text(
                            "Accept",
                            style: const TextStyle(
                              fontSize: 14,
                              color: AppColors.white,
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
