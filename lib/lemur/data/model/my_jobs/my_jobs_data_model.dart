import '../../../domain/entities/my_jobs/my_jobs_data.dart';
import 'job_post_model.dart';
import 'job_user_entry_model.dart';

class MyJobsDataModel extends MyJobsData {
  MyJobsDataModel({
    required List<JobPostModel> activePosts,
    required List<JobUserEntryModel> pendingRequests,
    required List<JobUserEntryModel> inProgressJobs,
    required List<JobUserEntryModel> cancelledJobs,
  }) : super(
    activePosts: activePosts,
    pendingRequests: pendingRequests,
    inProgressJobs: inProgressJobs,
    cancelledJobs: cancelledJobs,
  );

  factory MyJobsDataModel.fromJson(Map<String, dynamic> json) {
    return MyJobsDataModel(
      activePosts: (json['activePosts'] as List)
          .map((e) => JobPostModel.fromJson(e))
          .toList(),
      pendingRequests: (json['pendingRequests'] as List)
          .map((e) => JobUserEntryModel.fromJson(e))
          .toList(),
      inProgressJobs: (json['inProgressJobs'] as List)
          .map((e) => JobUserEntryModel.fromJson(e))
          .toList(),
      cancelledJobs: (json['cancelledJobs'] as List)
          .map((e) => JobUserEntryModel.fromJson(e))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() => {
    'activePosts':
    activePosts.map((e) => (e as JobPostModel).toJson()).toList(),
    'pendingRequests':
    pendingRequests.map((e) => (e as JobUserEntryModel).toJson()).toList(),
    'inProgressJobs':
    inProgressJobs.map((e) => (e as JobUserEntryModel).toJson()).toList(),
    'cancelledJobs':
    cancelledJobs.map((e) => (e as JobUserEntryModel).toJson()).toList(),
  };
}
