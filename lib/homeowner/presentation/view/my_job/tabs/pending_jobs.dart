import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lawn_lemur/cors/theme/app_colors.dart';
import 'package:lawn_lemur/homeowner/presentation/view/my_job/screens/rebookrequest_section_for_pending.dart';
import 'package:provider/provider.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import '../../../viewmodels/active_post/active_post_provider.dart';
import '../../../viewmodels/my_job/pending_jobs/my_jobs_provider_home_owner.dart';
import '../../../viewmodels/my_job/pending_jobs/rebook_request_provider.dart';
import '../widgets/active_post_card_widget.dart';
import '../widgets/pending_job_request_card.dart';

class PendingJobs extends StatefulWidget {
  const PendingJobs({super.key});

  @override
  State<PendingJobs> createState() => _PendingJobsState();
}

class _PendingJobsState extends State<PendingJobs> {
  final ScrollController _activePostScrollController = ScrollController();
  bool _isActivePostPaginationLoading = false;
  bool _isActivePostScrolling = false; // Debounce flag
  int _activePostPage = 1;

  @override
  void initState() {
    super.initState();
    // Reset provider state to clear stale data
    context.read<MyJobsProviderHomeOwner>().resetState();
    // Initial fetch for active posts and pending requests
    context.read<ActivePostProvider>().fetchActivePosts(page: _activePostPage);
    context.read<MyJobsProviderHomeOwner>().getAllRequest();
    context.read<RebookRequestProvider>().getRebookPendingAndPayableData(
      "pending",
    );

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
    if (!_isActivePostPaginationLoading &&
        context.read<ActivePostProvider>().hasMoreData) {
      setState(() {
        _isActivePostPaginationLoading = true;
        _activePostPage++;
      });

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
    final myJobsProvider = context.watch<MyJobsProviderHomeOwner>();
    final activePosts = activePostProvider.activePostEntity?.services ?? [];
    final pendingRequestData = myJobsProvider.pendingRequestModel?.data ?? [];

    return SingleChildScrollView(
      child: Column(
        children: [
          SizedBox(height: 24.h),
          // Active Posts Section
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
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
            padding: EdgeInsets.symmetric(horizontal: 20.w),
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
          // Pending Job Requests Section
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Pending Job Requests",
                  style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w600,
                    color: Colors.black,
                  ),
                ),
                SizedBox(height: 12.h),
                if (myJobsProvider.isLoading)
                  Center(
                    child: LoadingAnimationWidget.staggeredDotsWave(
                      color: AppColors.buttonColor,
                      size: 40.w,
                    ),
                  )
                else if (myJobsProvider.errorMessage == null &&
                    pendingRequestData.isEmpty)
                  const Center(child: Text("No pending requests available"))
                else if (myJobsProvider.errorMessage != null)
                    const Center(child: Text("Server error"))
                  else
                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: pendingRequestData.length,
                      itemBuilder: (context, i) => Padding(
                        padding: EdgeInsets.only(bottom: 12.h),
                        child: PendingJobRequestCard(
                          data: pendingRequestData[i],
                        ),
                      ),
                    ),
                SizedBox(height: 12.h),
                const RebookRequestSectionForPending(),
                SizedBox(height: 20.h),
              ],
            ),
          ),
        ],
      ),
    );
  }
}