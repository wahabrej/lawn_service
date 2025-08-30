import '../../../domain/entities/my_jobs/my_jobs_data.dart';
import '../../../domain/repositories/my_job/my_jobs_repository.dart';
import '../../datasources/remote/my_job/my_jobs_local_data_source.dart';
import '../../model/my_jobs/my_jobs_data_model.dart';

class MyJobsRepositoryImpl implements MyJobsRepository {
  final MyJobsLocalDataSource localDataSource;

  MyJobsRepositoryImpl({required this.localDataSource});

  @override
  Future<MyJobsData> fetchMyJobs() async {
    final MyJobsDataModel model = await localDataSource.getMyJobsData();
    return model;
  }
}
