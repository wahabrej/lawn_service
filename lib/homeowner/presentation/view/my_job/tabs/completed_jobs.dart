import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import '../../../../../cors/constants/api_endpoints.dart';
import '../../../../domain/entities/my_jobs/job_post.dart';
import '../../../../../cors/theme/app_colors.dart';
import '../../../viewmodels/active_post/active_post_provider.dart';
import '../../../viewmodels/my_job/complete_jobs/complete_all_appointment_jobs_provider.dart';
import '../../../viewmodels/my_job/pending_jobs/rebook_request_provider.dart';
import '../../../viewmodels/my_job/progress_job_viewmodel.dart';
import '../screens/rebook_service.dart';
import '../widgets/active_post_card_widget.dart';
import '../widgets/completed_job_card.dart';

class CompletedJobs extends StatefulWidget {
  const CompletedJobs({super.key});

  @override
  State<CompletedJobs> createState() => _CompletedJobsState();
}

class _CompletedJobsState extends State<CompletedJobs> {
  final ScrollController _activePostScrollController = ScrollController();
  bool _isActivePostPaginationLoading = false;
  bool _isActivePostScrolling = false; // Debounce flag
  int _activePostPage = 1;

  @override
  void initState() {
    super.initState();
    // Initial fetch for active posts and other data
    context.read<ActivePostProvider>().fetchActivePosts(page: _activePostPage);
    context.read<CompleteAllAppointmentJobsProvider>().fetchAllCompletedAppointments();
    context.read<ProgressJobProvider>().fetchProgressJobs("completed");
    context.read<RebookRequestProvider>().getRebookPendingAndPayableData("completed");

    // Add listener for active posts pagination
    _activePostScrollController.addListener(() {
      if (_activePostScrollController.position.pixels >=
          _activePostScrollController.position.maxScrollExtent - 50 &&
          !_isActivePostPaginationLoading &&
          !_isActivePostScrolling) {
        _isActivePostScrolling = true;
        _loadMoreActivePosts().then((_) {
          _isActivePostScrolling = false;
        });
      }
    });
  }

  // Function to load more active posts
  Future<void> _loadMoreActivePosts() async {
    if (!_isActivePostPaginationLoading && context.read<ActivePostProvider>().hasMoreData) {
      setState(() {
        _isActivePostPaginationLoading = true;
        _activePostPage++;
      });

      await context.read<ActivePostProvider>().fetchActivePosts(page: _activePostPage);

      setState(() {
        _isActivePostPaginationLoading = false;
      });
    }
  }

  @override
  void dispose() {
    _activePostScrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final completeAllJobsProvider = context.watch<CompleteAllAppointmentJobsProvider>();
    final provider = context.watch<ActivePostProvider>();
    final activePosts = provider.activePostEntity?.services ?? [];
    final progressProvider = context.watch<ProgressJobProvider>();
    final jobs = progressProvider.progressData?.data ?? [];

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 24.h),
          // Active Posts Section
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: Text(
              "Active Posts",
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
          ),
          SizedBox(height: 12.h),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: SizedBox(
              height: 424.h,
              child: provider.error != null
                  ? Center(child: Text("Server error"))
                  : Stack(
                children: [
                  ListView.builder(
                    controller: _activePostScrollController,
                    scrollDirection: Axis.horizontal,
                    itemCount: activePosts.length,
                    itemBuilder: (context, i) {
                      return Padding(
                        padding: EdgeInsets.only(
                          right: i < activePosts.length - 1 ? 12.w : 0,
                        ),
                        child: ActivePostCard(job: activePosts[i]),
                      );
                    },
                  ),
                  if (_isActivePostPaginationLoading)
                    Positioned(
                      right: 0,
                      top: 0,
                      bottom: 0,
                      child: Center(
                        child: SizedBox(
                          width: 40.w,
                          height: 40.h,
                          child: LoadingAnimationWidget.staggeredDotsWave(
                            color: AppColors.buttonColor, // Match theme
                            size: 40.w,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
          SizedBox(height: 24.h),
          // Job is Complete Section
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Job is Complete",
                  style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w600,
                    color: Colors.black,
                  ),
                ),
                SizedBox(height: 12.h),
                if (progressProvider.isLoading)
                  Center(
                    child: LoadingAnimationWidget.staggeredDotsWave(
                      color: AppColors.buttonColor, // Match theme
                      size: 40.w,
                    ),
                  )
                else if (progressProvider.error == null && jobs.isEmpty)
                  const Center(child: Text("No Complete job"))
                else if (progressProvider.error != null)
                    const Center(child: Text("Server error"))
                  else
                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: jobs.length,
                      itemBuilder: (context, i) => Padding(
                        padding: EdgeInsets.only(bottom: 12.h),
                        child: CompletedJobCard(
                          avatarUrl: jobs[i].workerId?.avatar != null
                              ? '${ApiEndpoints.baseUrl}/uploads/images/${jobs[i].workerId!.avatar}'
                              : 'assets/images/user.png',
                          name: jobs[i].workerId?.name ?? "No Name",
                          location: jobs[i].workerId?.address ?? "No Address",
                          jobId: jobs[i].sId ?? "Unknown",
                          workerId: jobs[i].workerId?.sId ?? "Unknown",
                          progressList: jobs[i].progress ?? [],
                          status: jobs[i].status ?? " N/A",
                        ),
                      ),
                    ),
                // RebookService(),
                SizedBox(height: 12.h),
                // RebookService(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}