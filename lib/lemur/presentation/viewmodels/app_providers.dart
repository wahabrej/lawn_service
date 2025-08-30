import 'package:lawn_lemur/lemur/presentation/viewmodels/profile/lemur_all_review_provider.dart';
import 'package:lawn_lemur/lemur/presentation/viewmodels/profile/profile_viewmodel.dart';
import 'package:lawn_lemur/lemur/presentation/viewmodels/profile/reliability_schore_notifire_provider.dart';
import 'package:lawn_lemur/lemur/presentation/viewmodels/profile_setup/multi_step_provider.dart'
    as multi_step;
import 'package:lawn_lemur/lemur/presentation/viewmodels/profile_setup/profile_photo_view_model.dart';
import 'package:lawn_lemur/lemur/presentation/viewmodels/recent_payout/recent_payouts_view_model.dart';
import 'package:lawn_lemur/lemur/presentation/viewmodels/total_balance/total_balance_provider.dart';
import 'package:lawn_lemur/lemur/presentation/viewmodels/withdraw_money/withdraw_money_viewmodel.dart';
import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';
import '../../../di/injection.dart';
import '../../../homeowner/presentation/viewmodels/check_user/check_user_viewmodel.dart';
import '../../../homeowner/presentation/viewmodels/profile_setup/profile_photo_view_model.dart'
    hide MultiStepProvider;
import 'home/home_viewmodel.dart';
import 'activity/activity_viewmodel.dart';
import 'home/mour_review_provider.dart';
import 'lemur_Auth/lemur_login_screen_provider.dart';
import 'my_job/confirm_schedule_job/confirm_schedule_jobs_provider.dart';
import 'my_job/lemur_single_job_detail_screen_provider.dart';
import 'my_job/my_job_viewmodel.dart';
import 'my_job/pending_jobs/lemur_pending_all_rebook_request_provider.dart';
import 'my_job/pending_jobs/pending_jobs_provider_lemur.dart';

class LemurAppProviders {
  static final List<SingleChildWidget> providers = [
    ChangeNotifierProvider(create: (_) => getIt<HomeProviderLemur>()),
    ChangeNotifierProvider(create: (_) => getIt<ProfilePhotoViewModel>()),
    ChangeNotifierProvider(create: (_) => getIt<MyJobViewModel>()),
    ChangeNotifierProvider(create: (_) => getIt<ActivityViewmodel>()),
    ChangeNotifierProvider(create: (_) => ProfileViewmodel()),
    ChangeNotifierProvider(create: (_) => HomeProviderLemur()),
    ChangeNotifierProvider(create: (_) => PendingJobsProviderLemur()),
    ChangeNotifierProvider(create: (_) => ConfirmScheduleJobsProvider()),
    ChangeNotifierProvider(create: (_) => LemurPendingAllRebookRequestProvider()),
    ChangeNotifierProvider(create: (_) => LemurLoginScreenProvider()),
    ChangeNotifierProvider(create: (_) => LemurAllReviewProvider()),
    ChangeNotifierProvider(create: (_) => ReliabilityScoreNotifier()),
    ChangeNotifierProvider(create: (_) => LemurSingleJobDetailScreenProvider()),
    ChangeNotifierProvider(create: (_) => MourReviewProvider()),
    ChangeNotifierProvider(
      create: (_) => getIt<multi_step.MultiStepProvider>(),
    ),
    ChangeNotifierProvider(create: (_) => getIt<TotalBalanceViewModel>()),
    ChangeNotifierProvider(create: (_) => getIt<WithdrawMoneyViewModel>()),
    ChangeNotifierProvider(create: (_) => getIt<RecentPayoutsViewModel>()),
  ];
}
