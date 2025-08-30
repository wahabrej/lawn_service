import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import '../../../../../cors/constants/api_endpoints.dart';
import '../../../../../cors/theme/app_colors.dart';
import '../../../viewmodels/active_post/active_post_provider.dart';
import '../../../viewmodels/my_job/pending_jobs/rebook_request_provider.dart';
import '../../../viewmodels/my_job/progress_job_viewmodel.dart';
import '../widgets/active_post_card_widget.dart';
import '../widgets/in_progress_job_card.dart';
import '../widgets/rebook_requests_section.dart' show RebookRequestsSection;

class ProgressJobs extends StatefulWidget {
  const ProgressJobs({super.key});

  @override
  State<ProgressJobs> createState() => _ProgressJobsState();
}

class _ProgressJobsState extends State<ProgressJobs> {
  final ScrollController _activePostScrollController = ScrollController();
  bool _isActivePostPaginationLoading = false;
  bool _isScrolling = false; // Debounce flag
  int _activePostPage = 1;

  @override
  void initState() {
    super.initState();
    // Initial fetch for active posts
    context.read<ActivePostProvider>().fetchActivePosts(page: _activePostPage);
    context.read<ProgressJobProvider>().fetchProgressJobs("confirmed");
    context.read<RebookRequestProvider>().getRebookPendingAndPayableData(
      "confirmed",
    );

    // Add a listener to detect when the user has scrolled to the bottom
    _activePostScrollController.addListener(() {
      if (_activePostScrollController.position.pixels >=
          _activePostScrollController.position.maxScrollExtent - 50 &&
          !_isActivePostPaginationLoading &&
          !_isScrolling) {
        _isScrolling = true;
        _loadMoreActivePosts().then((_) {
          _isScrolling = false;
        });
      }
    });
  }

  // Function to load more active posts (pagination)
  Future<void> _loadMoreActivePosts() async {
    if (!_isActivePostPaginationLoading &&
        context.read<ActivePostProvider>().hasMoreData) {
      setState(() {
        _isActivePostPaginationLoading = true;
        _activePostPage++;
      });

      // Fetch additional posts
      await context.read<ActivePostProvider>().fetchActivePosts(
        page: _activePostPage,
      );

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
    final activePostProvider = context.watch<ActivePostProvider>();
    final progressProvider = context.watch<ProgressJobProvider>();

    final activePosts = activePostProvider.activePostEntity?.services ?? [];
    final jobs = progressProvider.progressData?.data ?? [];

    return SingleChildScrollView(
      child: Column(
        children: [
          SizedBox(height: 24.h),

          // Active Jobs Section
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Active Posts",
                style: TextStyle(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w600,
                  color: Colors.black,
                ),
              ),
            ),
          ),
          SizedBox(height: 12.h),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: SizedBox(
              height: 424.h,
              child: activePostProvider.error != null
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
                            color: AppColors.buttonColor,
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

          // In Progress Jobs Section
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Job In Progress",
                  style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w600,
                    color: Colors.black,
                  ),
                ),
                SizedBox(height: 20.h),
                if (progressProvider.isLoading)
                  Center(
                    child: LoadingAnimationWidget.staggeredDotsWave(
                      color: AppColors.buttonColor,
                      size: 40.w,
                    ),
                  )
                else if (progressProvider.error == null && jobs.isEmpty)
                  const Center(child: Text("No Progress job"))
                else if (progressProvider.error != null)
                    const Center(child: Text("Server error"))
                  else
                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: jobs.length,
                      itemBuilder: (context, i) => Padding(
                        padding: EdgeInsets.only(bottom: 12.h),
                        child: InProgressJobCard(
                          avatarUrl: jobs[i].workerId?.avatar != null
                              ? '${ApiEndpoints.baseUrl}/uploads/images/${jobs[i].workerId!.avatar}'
                              : 'assets/images/user.png',
                          name: jobs[i].workerId?.name ?? "No Name",
                          location: jobs[i].userId?.address ?? "No Address",
                          jobId: jobs[i].sId ?? "Unknown",
                          progressList: jobs[i].progress ?? [],
                        ),
                      ),
                    ),
                SizedBox(height: 12.h),
                RebookRequestsSection(),
                SizedBox(height: 20.h),
              ],
            ),
          ),
        ],
      ),
    );
  }
}