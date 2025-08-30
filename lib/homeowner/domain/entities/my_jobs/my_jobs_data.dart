import 'job_post.dart';
import 'job_user_entry.dart';

class MyJobsData {
  final List<JobPost> activePosts;
  final List<JobUserEntry> pendingRequests;
  final List<JobUserEntry> inProgressJobs;
  final List<JobUserEntry> cancelledJobs;

  MyJobsData({
    required this.activePosts,
    required this.pendingRequests,
    required this.inProgressJobs,
    required this.cancelledJobs,
  });
}
