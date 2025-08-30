import 'package:lawn_lemur/homeowner/presentation/viewmodels/auth/otp_verification_provider.dart';
import 'package:lawn_lemur/homeowner/presentation/viewmodels/check_user/check_user_viewmodel.dart';
import 'package:lawn_lemur/homeowner/presentation/viewmodels/job_status/job_status_viewmodel.dart';
import 'package:lawn_lemur/homeowner/presentation/viewmodels/post_job/post_job_provider.dart';
import 'package:lawn_lemur/homeowner/presentation/viewmodels/auth/otp_verification_provider.dart';
import 'package:lawn_lemur/homeowner/presentation/viewmodels/active_post/active_post_provider.dart';
import 'package:lawn_lemur/homeowner/presentation/viewmodels/auth/login_provider.dart';
import 'package:lawn_lemur/homeowner/presentation/viewmodels/auth/otp_verification_provider.dart';
import 'package:lawn_lemur/homeowner/presentation/viewmodels/post_job/post_job_provider.dart';
import 'package:lawn_lemur/homeowner/presentation/viewmodels/active_post/active_post_provider.dart';
import 'package:lawn_lemur/homeowner/presentation/viewmodels/auth/login_provider.dart';
import 'package:lawn_lemur/homeowner/presentation/viewmodels/profile/mower_all_review_list_provider.dart';
import 'package:lawn_lemur/homeowner/presentation/viewmodels/refund/refund_request_provider.dart';
import 'package:lawn_lemur/homeowner/presentation/viewmodels/single_service/single_service_viewmodel.dart';
import 'package:lawn_lemur/homeowner/presentation/viewmodels/stripe_payment/apply_voucher_provider.dart';
import 'package:lawn_lemur/homeowner/presentation/viewmodels/stripe_payment/stripe_connect_provider.dart';
import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

import '../../../di/injection.dart';
import 'active_post/active_post_provider.dart';
import 'activity/activity_viewmodel.dart';
import 'auth/google_auth_provider.dart';
import 'auth/login_provider.dart';
import 'auth/otp_verification_provider_home_owner.dart';
import 'auth/owner_signup_screen_provider.dart';
import 'auth/register_provider.dart';
import 'favourite_lemur/favorite_lemur_provider.dart';
import 'forgot_password/forgot_password_provider.dart';
import 'forgot_password/reset_password_provider.dart';
import 'home/home_viewmodel.dart';
import 'my_job/complete_jobs/complete_all_appointment_jobs_provider.dart';
import 'my_job/complete_jobs/mower_create_rebook_provider.dart';
import 'my_job/my_job_viewmodel.dart';
import 'my_job/pending_jobs/my_jobs_provider_home_owner.dart';
import 'my_job/pending_jobs/rebook_request_provider.dart';
import 'my_job/progress_job_viewmodel.dart';
import 'profile/profile_viewmodel.dart';
import 'profile_setup/profile_photo_view_model.dart';

class AppProviders {
  static final List<SingleChildWidget> providers = [
    ChangeNotifierProvider(create: (_) => getIt<HomeViewmodel>()),
    ChangeNotifierProvider(create: (_) => ProfilePhotoViewModel()),
    ChangeNotifierProvider(create: (_) => getIt<MyJobViewModel>()),
    ChangeNotifierProvider(create: (_) => getIt<ActivityViewmodel>()),
    ChangeNotifierProvider(create: (_) => ProfileViewmodel()),
    ChangeNotifierProvider(create: (_) => OwnerSignupScreenProvider()),
    ChangeNotifierProvider(create: (_) => getIt<RegisterProvider>()),
    ChangeNotifierProvider(create: (_) => getIt<OtpVerificationProvider>()),
    ChangeNotifierProvider(create: (_) => getIt<LoginProvider>()),
    ChangeNotifierProvider(create: (_) => getIt<PostJobProvider>()),
    ChangeNotifierProvider(create: (_) => getIt<ActivePostProvider>()),
    ChangeNotifierProvider(create: (_) => OtpVerificationProviderHomeOwner()),

    ChangeNotifierProvider(create: (_) => getIt<OtpVerificationProvider>()),
    ChangeNotifierProvider(create: (_) => getIt<LoginProvider>()),
    ChangeNotifierProvider(create: (_) => getIt<ActivePostProvider>()),
    ChangeNotifierProvider(create: (_) => OtpVerificationProviderHomeOwner()),

    ChangeNotifierProvider(create: (_) => getIt<OtpVerificationProvider>()),
    ChangeNotifierProvider(create: (_) => getIt<LoginProvider>()),
    ChangeNotifierProvider(create: (_) => getIt<ActivePostProvider>()),
    ChangeNotifierProvider(create: (_) => OtpVerificationProviderHomeOwner()),
    ChangeNotifierProvider(create: (_) => MyJobsProviderHomeOwner()),
    ChangeNotifierProvider(create: (_) => CompleteAllAppointmentJobsProvider()),
    ChangeNotifierProvider(create: (_) => MowerCreateRebookProvider()),
    ChangeNotifierProvider(create: (_) => PostJobProvider()),
    ChangeNotifierProvider(create: (_) => RebookRequestProvider()),
    ChangeNotifierProvider(create: (_) => ApplyVoucherProvider()),
    ChangeNotifierProvider(create: (_) => GoogleSignInProvider()),
    ChangeNotifierProvider(create: (_) => MowerAllReviewListProvider()),
    ChangeNotifierProvider(create: (_) => HomeViewmodel()),

    ChangeNotifierProvider(create: (_) => getIt<OtpVerificationProvider>()),
    ChangeNotifierProvider(create: (_) => getIt<SingleServiceViewModel>()),
    ChangeNotifierProvider(create: (_) => getIt<ForgotPasswordProvider>()),
    ChangeNotifierProvider(create: (_) => getIt<ResetPasswordProvider>()),
    ChangeNotifierProvider(create: (_) => getIt<FavoriteLemurProvider>()),
    ChangeNotifierProvider(create: (_) => getIt<StripeConnectProvider>()),
    ChangeNotifierProvider(create: (_) => getIt<CheckUserViewModel>()),
    ChangeNotifierProvider(create: (_) => getIt<ProgressJobProvider>()),
    ChangeNotifierProvider(create: (_) => getIt<RefundRequestProvider>()),
    ChangeNotifierProvider(create: (_) => getIt<JobStatusViewModel>()),
  ];
}
