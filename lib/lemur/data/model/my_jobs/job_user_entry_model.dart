import '../../../domain/entities/my_jobs/job_user_entry.dart';
import 'user_info_model.dart';

class JobUserEntryModel extends JobUserEntry {
  JobUserEntryModel({
    required String jobId,
    required UserInfoModel user,
  }) : super(
    jobId: jobId,
    user: user,
  );

  factory JobUserEntryModel.fromJson(Map<String, dynamic> json) {
    return JobUserEntryModel(
      jobId: json['jobId'],
      user: UserInfoModel.fromJson(json['user']),
    );
  }

  Map<String, dynamic> toJson() => {
    'jobId': jobId,
    'user': (user as UserInfoModel).toJson(),
  };
}
