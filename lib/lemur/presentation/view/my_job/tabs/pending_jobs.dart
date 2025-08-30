import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lawn_lemur/cors/constants/api_endpoints.dart';
import 'package:provider/provider.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import '../../../../../cors/theme/app_colors.dart';
import '../../../../domain/entities/my_jobs/job_request.dart';
import '../../../viewmodels/my_job/pending_jobs/lemur_pending_all_rebook_request_provider.dart';
import '../../../viewmodels/my_job/pending_jobs/pending_jobs_provider_lemur.dart';
import '../widgets/pending_job_request_card.dart';
import '../widgets/rebook_requests_section.dart';

class PendingJobs extends StatelessWidget {
  const PendingJobs({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<PendingJobsProviderLemur>(context);
    final rebookProvider = Provider.of<LemurPendingAllRebookRequestProvider>(
      context,
    );

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (provider.allPendingRequestLemurModel == null && !provider.isLoading) {
        provider.getPendingRequestLemur();
      }
      if (rebookProvider.rebookData == null && !rebookProvider.isLoading) {
        rebookProvider.lemurPendingAllRebookRequest();
      }
    });

    return RefreshIndicator(
      onRefresh: () async {
        await provider.getPendingRequestLemur();
        await rebookProvider.lemurPendingAllRebookRequest();
      },
      child: ListView(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
        children: [
          SizedBox(height: 20.h),

          Text(
            "Pending Job Requests",
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.w600,
              color: Colors.black,
            ),
          ),
          SizedBox(height: 12.h),

          if (provider.isLoading)
            Center(
              child: LoadingAnimationWidget.staggeredDotsWave(
                color: AppColors.buttonColor, // Match theme
                size: 40.w,
              ),
            )
          else if (provider.errorMessage != null)
            Center(
              child: Text(
                "server error !",
                style: TextStyle(color: Colors.red, fontSize: 16.sp),
              ),
            )
          else if (provider.errorMessage == null &&
                provider.allPendingRequestLemurModel == null)
              Center(
                child: Text(
                  "No pending job requests ",
                  style: TextStyle(color: Colors.red, fontSize: 16.sp),
                ),
              )
            else if (provider.allPendingRequestLemurModel?.data != null)
                ...provider.allPendingRequestLemurModel!.data!.expand((data) {
                  final jobRequests =
                      data.jobrequests
                          ?.where((jr) => jr.status == 'pending')
                          .map(
                            (jr) => JobRequest(
                          avatarUrl: data.lawncoverphoto ?? "",
                          serViceId: '${jr.userId}',
                          location: data.address ?? 'N/A',
                          jobId: data.sId ?? '',
                          price: data.price.toString() ?? '',
                        ),
                      )
                          .toList() ??
                          [];
                  return jobRequests.map(
                        (request) => Padding(
                      padding: EdgeInsets.only(bottom: 12.h),
                      child: PendingJobRequestCard(request: request),
                    ),
                  );
                }).toList()
              else
                Center(
                  child: Text(
                    'No pending job requests available.',
                    style: TextStyle(fontSize: 16.sp, color: Colors.grey),
                  ),
                ),

          SizedBox(height: 24.h),

          // Rebook Requests Section
          Text(
            "Rebook Requests Payable",
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.w600,
              color: Colors.black,
            ),
          ),
          SizedBox(height: 12.h),

          if (rebookProvider.isLoading)
            Center(
              child: LoadingAnimationWidget.staggeredDotsWave(
                color: AppColors.buttonColor, // Match theme
                size: 40.w,
              ),
            )
          else if (rebookProvider.errorMessage == null &&
              rebookProvider.rebookData == null)
            Center(
              child: Text(
                "No payable rebook request available",
                style: TextStyle(color: Colors.black, fontSize: 14.sp),
              ),
            )
          else if (rebookProvider.errorMessage != null)
              Center(
                child: Text(
                  "server error",
                  style: TextStyle(color: Colors.red, fontSize: 14.sp),
                ),
              )
            else if (rebookProvider.rebookData?.service?.isNotEmpty ?? false)
                ...rebookProvider.rebookData!.service!.map((service) {
                  return Padding(
                    padding: EdgeInsets.only(bottom: 12.h),
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        border: Border.all(color: Colors.grey.shade300),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: RebookRequestsSection(service: service),
                    ),
                  );
                }).toList()
              else
                Text(
                  "No rebook requests available.",
                  style: TextStyle(fontSize: 16.sp, color: Colors.grey),
                ),
        ],
      ),
    );
  }
}