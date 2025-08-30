import '../../entities/my_jobs/my_jobs_data.dart';
import '../../repositories/my_job/my_jobs_repository.dart';

class FetchMyJobs {
  final MyJobsRepository repository;

  FetchMyJobs(this.repository);

  Future<MyJobsData> call() {
    return repository.fetchMyJobs();
  }
}
