import 'package:get_it/get_it.dart';
import 'package:lawn_lemur/lemur/presentation/viewmodels/recent_payout/recent_payouts_view_model.dart';
import 'package:lawn_lemur/lemur/presentation/viewmodels/total_balance/total_balance_provider.dart';
import 'package:lawn_lemur/lemur/presentation/viewmodels/withdraw_money/withdraw_money_viewmodel.dart';
import '../lemur/data/datasources/remote/activity/activity_data_source.dart';
import '../lemur/data/datasources/remote/home_remote_datasource.dart';
import '../lemur/data/datasources/remote/my_job/my_jobs_local_data_source.dart';
import '../lemur/data/repositories/activity/activity_repository_impl.dart';
import '../lemur/data/repositories/home/home_repository.dart';
import '../lemur/data/repositories/my_job/my_jobs_repository_impl.dart';
import '../lemur/domain/repositories/activity/activity_repository.dart';
import '../lemur/domain/repositories/home/home_repository.dart';
import '../lemur/domain/repositories/my_job/my_jobs_repository.dart';
import '../lemur/domain/usecases/activity/fetch_activity.dart';
import '../lemur/domain/usecases/my_job/fetch_my_jobs.dart';
import '../lemur/domain/usecases/usecases.dart';
import '../lemur/presentation/viewmodels/activity/activity_viewmodel.dart';
import '../lemur/presentation/viewmodels/home/home_viewmodel.dart';
import '../lemur/presentation/viewmodels/my_job/my_job_viewmodel.dart';
import '../lemur/presentation/viewmodels/profile_setup/multi_step_provider.dart' as multi_step;
import '../lemur/presentation/viewmodels/profile_setup/profile_photo_view_model.dart';

final GetIt getIt = GetIt.instance;

Future<void> configureLemurDependencies() async {
  // Data Sources
  getIt.registerLazySingleton<HomeRemoteDataSource>(
        () => HomeRemoteDataSource(),
  );
  getIt.registerLazySingleton<MyJobsLocalDataSource>(
        () => MyJobsLocalDataSourceImpl(),
  );
  getIt.registerLazySingleton<ActivityDataSource>(
        () => ActivityDataSourceImpl(),
  );

  // Repository
  getIt.registerLazySingleton<HomeRepository>(
        () => HomeRepositoryImpl(remote: getIt(), local: getIt()),
  );
  getIt.registerLazySingleton<MyJobsRepository>(
        () => MyJobsRepositoryImpl(localDataSource: getIt()),
  );
  getIt.registerLazySingleton<ActivityRepository>(
        () => ActivityRepositoryImpl(activityDataSource: getIt()),
  );

  // Use Cases
  getIt.registerLazySingleton<GetHomeDataUseCase>(
        () => GetHomeDataUseCase(repository: getIt()),
  );
  getIt.registerLazySingleton<FetchMyJobs>(
        () => FetchMyJobs(getIt()),
  );
  getIt.registerLazySingleton<FetchActivity>(
        () => FetchActivity(getIt()),
  );

  // ViewModels / Providers
  // getIt.registerFactory<HomeProvider>(
  //       () => HomeProvider(getHomeDataUseCase: getIt()),
  // );
  getIt.registerFactory<MyJobViewModel>(
        () => MyJobViewModel(fetchMyJobs: getIt()),
  );
  getIt.registerFactory<ActivityViewmodel>(
        () => ActivityViewmodel(fetchActivity: getIt()),
  );

  // getIt.registerFactory<ProfilePhotoViewModel>(
  //       () => ProfilePhotoViewModel(),
  // );
  getIt.registerLazySingleton(() => multi_step.MultiStepProvider());

  getIt.registerFactory<TotalBalanceViewModel>(
        () => TotalBalanceViewModel(),
  );

  getIt.registerFactory<WithdrawMoneyViewModel>(
        () => WithdrawMoneyViewModel(),
  );
  getIt.registerFactory<RecentPayoutsViewModel>(
        () => RecentPayoutsViewModel(),
  );

}
