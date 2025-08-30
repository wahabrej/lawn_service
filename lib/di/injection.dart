import 'package:get_it/get_it.dart';
import 'package:lawn_lemur/cors/services/stripe_account_id_storage.dart';
import 'package:lawn_lemur/homeowner/data/datasources/remote/auth/auth_remote_datasource.dart';
import 'package:lawn_lemur/homeowner/data/repositories/auth/auth_repository_impl.dart';
import 'package:lawn_lemur/homeowner/domain/repositories/auth/auth_repository.dart';
import 'package:lawn_lemur/homeowner/domain/usecases/auth/verify_email_otp_usecase.dart';
import 'package:lawn_lemur/homeowner/domain/usecases/single_service/get_service_by_id.dart';
import 'package:lawn_lemur/homeowner/presentation/viewmodels/auth/otp_verification_provider.dart';
import 'package:lawn_lemur/cors/services/user_id_storage.dart';
import 'package:lawn_lemur/cors/services/user_type_storage.dart';
import 'package:lawn_lemur/homeowner/data/datasources/remote/auth/auth_remote_datasource.dart';
import 'package:lawn_lemur/homeowner/data/repositories/auth/auth_repository_impl.dart';
import 'package:lawn_lemur/homeowner/domain/repositories/auth/auth_repository.dart';
import 'package:lawn_lemur/homeowner/domain/usecases/auth/verify_email_otp_usecase.dart';
import 'package:lawn_lemur/homeowner/presentation/viewmodels/auth/otp_verification_provider.dart';
import 'package:lawn_lemur/homeowner/presentation/viewmodels/check_user/check_user_viewmodel.dart';
import 'package:lawn_lemur/homeowner/presentation/viewmodels/forgot_password/forgot_password_provider.dart';
import 'package:lawn_lemur/homeowner/presentation/viewmodels/forgot_password/reset_password_provider.dart';
import 'package:lawn_lemur/homeowner/presentation/viewmodels/job_status/job_status_viewmodel.dart';
import 'package:lawn_lemur/homeowner/presentation/viewmodels/my_job/progress_job_viewmodel.dart';
import 'package:lawn_lemur/homeowner/presentation/viewmodels/refund/refund_request_provider.dart';
import 'package:lawn_lemur/homeowner/presentation/viewmodels/single_service/single_service_viewmodel.dart';
import 'package:lawn_lemur/homeowner/presentation/viewmodels/stripe_payment/stripe_connect_provider.dart';
import '../cors/services/api_services.dart';
import '../cors/services/token_storage.dart';
import '../homeowner/data/datasources/remote/active_post/active_post_remote_data_source.dart';
import '../cors/services/token_storage.dart';
import '../homeowner/data/datasources/remote/active_post/active_post_remote_data_source.dart';
import '../homeowner/data/datasources/remote/activity/activity_data_source.dart';
import '../homeowner/data/datasources/remote/auth/register_remote_data_source.dart';
import '../homeowner/data/datasources/remote/home_remote_datasource.dart';
import '../homeowner/data/datasources/remote/my_job/my_jobs_local_data_source.dart';
import '../homeowner/data/datasources/remote/single_service/service_api.dart';
import '../homeowner/data/repositories/active_post/active_post_repository_impl.dart';
import '../homeowner/data/repositories/activity/activity_repository_impl.dart';
import '../homeowner/data/repositories/auth/login_repository_impl.dart';
import '../homeowner/data/repositories/auth/register_repository_impl.dart';
import '../homeowner/data/repositories/home/home_repository.dart';
import '../homeowner/data/repositories/my_job/my_jobs_repository_impl.dart';
import '../homeowner/data/repositories/single_service/service_repository_impl.dart';
import '../homeowner/domain/repositories/active_post/active_post_repository.dart';
import '../homeowner/domain/repositories/activity/activity_repository.dart';
import '../homeowner/domain/repositories/auth/login_repository.dart';
import '../homeowner/domain/repositories/auth/register_repository.dart';
import '../homeowner/domain/repositories/home/home_repository.dart';
import '../homeowner/domain/repositories/my_job/my_jobs_repository.dart';
import '../homeowner/domain/repositories/single_service/service_repository.dart';
import '../homeowner/domain/usecases/active_post/get_all_active_posts_usecase.dart';
import '../homeowner/domain/usecases/activity/fetch_activity.dart';
import '../homeowner/domain/usecases/auth/login_usecase.dart';
import '../homeowner/domain/usecases/auth/register_usecase.dart';
import '../homeowner/domain/usecases/my_job/fetch_my_jobs.dart';
import '../homeowner/domain/usecases/usecases.dart';
import '../homeowner/presentation/viewmodels/active_post/active_post_provider.dart';
import '../homeowner/presentation/viewmodels/activity/activity_viewmodel.dart';
import '../homeowner/presentation/viewmodels/auth/login_provider.dart';
import '../homeowner/presentation/viewmodels/auth/register_provider.dart';
import '../homeowner/presentation/viewmodels/favourite_lemur/favorite_lemur_provider.dart';
import '../homeowner/presentation/viewmodels/home/home_viewmodel.dart';
import '../homeowner/presentation/viewmodels/my_job/my_job_viewmodel.dart';

import 'package:dio/dio.dart';

// New imports for PostJob
import '../homeowner/data/repositories/post_job/post_job_repository_impl.dart';
import '../homeowner/domain/repositories/post_job/post_job_repository.dart';
import '../homeowner/domain/usecases/post_job/create_post_job_usecase.dart';

import 'package:dio/dio.dart';

import '../homeowner/presentation/viewmodels/post_job/post_job_provider.dart';

final GetIt getIt = GetIt.instance;

Future<void> configureDependencies() async {
  // Register Core Services
  getIt.registerLazySingleton<ApiService>(() => ApiService());

  // Register Dio as a singleton
  getIt.registerLazySingleton<Dio>(() => Dio());

  // Register Feature – Data Sources
  getIt.registerLazySingleton<HomeRemoteDataSource>(() => HomeRemoteDataSource());
  getIt.registerLazySingleton<MyJobsLocalDataSource>(() => MyJobsLocalDataSourceImpl());
  getIt.registerLazySingleton<ActivityDataSource>(() => ActivityDataSourceImpl());

  // Register Auth Remote DataSource with Dio injected
  getIt.registerLazySingleton<AuthRemoteDataSource>(
        () => AuthRemoteDataSource(getIt()), // Injecting Dio here
  );

  // Register Feature – Repositories
  getIt.registerLazySingleton<HomeRepository>(
        () => HomeRepositoryImpl(remote: getIt(), local: getIt()),
  );
  getIt.registerLazySingleton<MyJobsRepository>(
        () => MyJobsRepositoryImpl(localDataSource: getIt()),
  );
  getIt.registerLazySingleton<ActivityRepository>(
        () => ActivityRepositoryImpl(activityDataSource: getIt()),
  );
  getIt.registerLazySingleton<AuthRepository>(
        () => AuthRepositoryImpl(getIt()),
  );

  // Register PostJob Repository (new repository for post job feature)
  getIt.registerLazySingleton<PostJobRepository>(
        () => PostJobRepositoryImpl(
      apiService: getIt<ApiService>(),
      tokenStorage: getIt<TokenStorage>(),
      userIdStorage: getIt<UserIdStorage>(),
    ),
  );

  // Register Feature – Use Cases
  // Register PostJob UseCase (new use case for creating post job)
  getIt.registerLazySingleton<CreatePostJobUseCase>(
        () => CreatePostJobUseCase(getIt<PostJobRepository>()),
  );

  // Register Feature – Use Cases
  getIt.registerLazySingleton<GetHomeDataUseCase>(
        () => GetHomeDataUseCase(repository: getIt()),
  );
  getIt.registerLazySingleton<FetchMyJobs>(() => FetchMyJobs(getIt()));
  getIt.registerLazySingleton<FetchActivity>(() => FetchActivity(getIt()));
  getIt.registerLazySingleton<VerifyEmailOtpUseCase>(() => VerifyEmailOtpUseCase(getIt()));

  // Register Feature – Providers
  // getIt.registerFactory<HomeProvider>(
  //       () => HomeProvider(getHomeDataUseCase: getIt()),
  // );
  getIt.registerFactory<MyJobViewModel>(
        () => MyJobViewModel(fetchMyJobs: getIt()),
  );
  getIt.registerFactory<ActivityViewmodel>(
        () => ActivityViewmodel(fetchActivity: getIt()),
  );
  getIt.registerFactory<OtpVerificationProvider>(
        () => OtpVerificationProvider(verifyEmailOtpUseCase: getIt()),
  );


  getIt.registerLazySingleton<RegisterRepository>(
        () => RegisterRepositoryImpl(getIt()),
  );

  getIt.registerFactory<RegisterProvider>(
        () => RegisterProvider(getIt()),
  );


  // Register PostJob Provider (new provider to manage post job UI state)
  // getIt.registerFactory<PostJobProvider>(
  //       () => PostJobProvider(createPostJobUseCase: getIt<CreatePostJobUseCase>()),
  // );

  // Register Feature – Register Provider and Use Case
  getIt.registerLazySingleton<RegisterRemoteDataSource>(
        () => RegisterRemoteDataSourceImpl(getIt()),
  );

  getIt.registerLazySingleton<RegisterUseCase>(
        () => RegisterUseCase(getIt()),
  );


  // Token Storage
  getIt.registerLazySingleton<TokenStorage>(() => TokenStorage());

  // userId Storage
  getIt.registerLazySingleton<UserIdStorage>(() => UserIdStorage());

  getIt.registerLazySingleton<UserTypeStorage>(() => UserTypeStorage());
  getIt.registerLazySingleton<StripeAccountIdStorage>(() => StripeAccountIdStorage());


  // Register Login Feature
  getIt.registerLazySingleton<LoginRepository>(
          () => LoginRepositoryImpl(getIt<ApiService>(), getIt<TokenStorage>(), getIt<UserIdStorage>(), getIt<UserTypeStorage>(), getIt<StripeAccountIdStorage>()));

  getIt.registerLazySingleton<LoginUseCase>(
        () => LoginUseCase(getIt()),
  );

  getIt.registerFactory<LoginProvider>(
        () => LoginProvider(loginUseCase: getIt()),
  );

  // Active Post Feature – Data Source
  getIt.registerLazySingleton<ActivePostRemoteDataSource>(
        () => ActivePostRemoteDataSourceImpl(getIt<ApiService>()),
  );

// Active Post Feature – Repository
  getIt.registerLazySingleton<ActivePostRepository>(
        () => ActivePostRepositoryImpl(getIt<ActivePostRemoteDataSource>()),
  );

// Active Post Feature – Use Case
  getIt.registerLazySingleton<GetAllActivePostsUseCase>(
        () => GetAllActivePostsUseCase(getIt<ActivePostRepository>()),
  );

// Active Post Feature – Provider
  getIt.registerFactory<ActivePostProvider>(
        () => ActivePostProvider(getIt<GetAllActivePostsUseCase>()),
  );

  getIt.registerFactory<SingleServiceViewModel>(
        () => SingleServiceViewModel(getIt<GetServiceById>()),
  );


  getIt.registerLazySingleton<ServiceApi>(
        () => ServiceApi(),
  );
  getIt.registerLazySingleton<ServiceRepository>(
        () => ServiceRepositoryImpl(getIt<ServiceApi>()),
  );
  getIt.registerLazySingleton<GetServiceById>(
        () => GetServiceById(getIt<ServiceRepository>()),
  );

  getIt.registerFactory<ForgotPasswordProvider>(
      () => ForgotPasswordProvider()
  );
  getIt.registerFactory<ResetPasswordProvider>(
          () => ResetPasswordProvider()
  );
  getIt.registerFactory<FavoriteLemurProvider>(
          () => FavoriteLemurProvider()
  );
  getIt.registerFactory<StripeConnectProvider>(
          () => StripeConnectProvider()
  );
  getIt.registerFactory<CheckUserViewModel>(
          () => CheckUserViewModel()
  );
  getIt.registerFactory<ProgressJobProvider>(
          () => ProgressJobProvider()
  );
  getIt.registerFactory<RefundRequestProvider>(
          () => RefundRequestProvider()
  );
  getIt.registerFactory<JobStatusViewModel>(
          () => JobStatusViewModel()
  );


}


