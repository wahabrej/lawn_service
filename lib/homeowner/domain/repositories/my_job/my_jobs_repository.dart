import '../../entities/my_jobs/my_jobs_data.dart';

abstract class MyJobsRepository {
  Future<MyJobsData> fetchMyJobs();
}
