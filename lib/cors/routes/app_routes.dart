import 'package:flutter/material.dart';
import 'package:lawn_lemur/homeowner/presentation/view/auth/components/login/components/send_otp/otp_input_forgot_password.dart';
import 'package:lawn_lemur/homeowner/presentation/view/my_job/screens/rebook_service.dart';
import 'package:lawn_lemur/homeowner/presentation/view/profile/app_design_by/app_designed_dy_screen.dart';
import 'package:lawn_lemur/homeowner/presentation/view/profile/app_design_by/app_designed_dy_screen.dart';
import '../../homeowner/presentation/view/activity/screen/activity_screen.dart';
import '../../homeowner/presentation/view/auth/components/account_create_complete/account_create_complete.dart';
import '../../homeowner/presentation/view/auth/components/create_account/register_screen.dart';
import '../../homeowner/presentation/view/auth/components/login/components/confirm_otp/confirm_otp_screen.dart';
import '../../homeowner/presentation/view/auth/components/login/components/reset_password/reset_password_screen.dart';
import '../../homeowner/presentation/view/auth/components/login/components/send_otp/verify_otp_screen.dart';
import '../../homeowner/presentation/view/auth/components/login/login_screen.dart';
import '../../homeowner/presentation/view/auth/components/otp_screen/otp_screen_home_owner.dart';
import '../../homeowner/presentation/view/create_job_post/create_job_post_screen.dart';
import '../../homeowner/presentation/view/home/edit_job_post/edit_post_screen.dart';
import '../../homeowner/presentation/view/home/job_details/job_details_screen.dart';
import '../../homeowner/presentation/view/home/job_profile_detail/job_profile_detail_screen.dart';
import '../../homeowner/presentation/view/location/location.dart';
import '../../homeowner/presentation/view/my_job/screens/confirm_payment.dart';
import '../../homeowner/presentation/view/my_job/screens/mowing_completed_screen.dart';
import '../../homeowner/presentation/view/my_job/screens/my_jobs_screen.dart';
import '../../homeowner/presentation/view/my_job/screens/payment_success_screen.dart';
import '../../homeowner/presentation/view/my_job/screens/refund_screen.dart';
import '../../homeowner/presentation/view/my_job/screens/see_lemur_work_screen.dart';
import '../../homeowner/presentation/view/navigation/bottom_nav_screen.dart';
import '../../homeowner/presentation/view/notification/notification_screen.dart';
import '../../homeowner/presentation/view/profile/about_app/about_app_screen.dart';
import '../../homeowner/presentation/view/profile/bank_info/bank_info_screen.dart';
import '../../homeowner/presentation/view/profile/bank_info/screens/owner_bank_info_screen.dart';
import '../../homeowner/presentation/view/profile/bank_info/screens/owner_card_info_screen.dart';
import '../../homeowner/presentation/view/profile/customer_support/customer_support_screen.dart';
import '../../homeowner/presentation/view/profile/edit_profile/screen/edit_profile_screen.dart';
import '../../homeowner/presentation/view/profile/favorite_lemur/favorite_lemur_screen.dart';
import '../../homeowner/presentation/view/profile/invite_friend/invite_friend_screen.dart';
import '../../homeowner/presentation/view/profile/job_status/job_status_screen.dart';
import '../../homeowner/presentation/view/profile/profile_screen.dart';
import '../../homeowner/presentation/view/profile/review/review_screen.dart';
import '../../homeowner/presentation/view/profile/voucher/voucher_screen.dart';
import '../../homeowner/presentation/view/profile/widget/voucher_card.dart';
import '../../homeowner/presentation/view/profile_setup/screen/add_card_screen.dart';
import '../../homeowner/presentation/view/profile_setup/screen/add_lawn_photo_screen.dart';
import '../../homeowner/presentation/view/profile_setup/screen/address_input_screen.dart';
import '../../homeowner/presentation/view/profile_setup/screen/profile_setup_screen.dart';
import '../../lemur/presentation/view/auth/components/login/login_screen.dart';
import '../../lemur/presentation/view/earning/lemur_earning_screen.dart';
import '../../lemur/presentation/view/profile/review/review_screen.dart';
import '../../views/choose_account.dart';
import '../../views/splash_screen/splash_screen.dart';
import 'route_names.dart';

class AppRoutes {
  static const String initialRoute = RouteNames.splashScreen;

  static final Map<String, WidgetBuilder> routes = {
    RouteNames.profileSetup: (context) => const ProfileSetup(),
    RouteNames.addressInputScreen: (context) => const AddressInputScreen(),
    RouteNames.addLawnPhotoScreen: (context) => const AddLawnPhotoScreen(),
    RouteNames.addCardScreen: (context) => const AddCardScreen(),
    RouteNames.splashScreen: (context) => const SplashScreen(),
    RouteNames.loginScreen: (context) => LemurLoginScreen(),
    RouteNames.chooseAccount: (context) => const ChooseAccount(),
    RouteNames.registerScreen: (context) => RegisterScreen(),
    RouteNames.otpScreenHomeOwner: (context) => OtpScreenHomeOwner(),
    RouteNames.accountCreateComplete: (context) => AccountCreateComplete(),
    RouteNames.verifyOtpScreen: (context) => VerifyOtpScreen(),
   // RouteNames.confirmOtpScreen: (context) => ConfirmOtpScreen(),
    RouteNames.resetPasswordScreen: (context) => ResetPasswordScreen(),
    RouteNames.parentScreen: (context) => ParentScreen(),
    RouteNames.myJobsScreen: (context) => MyJobsScreen(),
    RouteNames.parentScreens: (context) => ParentScreen(),
    RouteNames.profileScreen: (context) => ProfileScreen(),
    RouteNames.jobProfileDetailScreen: (context) => JobProfileDetailScreen(),
    RouteNames.voucherCard: (context) => VoucherCard(),
    RouteNames.voucherScreen: (context) => VoucherScreen(),
    RouteNames.reviewScreen: (context) => ReviewScreen(),
    RouteNames.reviewScreenLemure: (context) => ReviewScreenLemure(),
    RouteNames.favoriteLemurScreen: (context) => FavoriteLemurScreen(),
    RouteNames.inviteFriendScreen: (context) => InviteFriendScreen(),
    RouteNames.bankInfoScreen: (context) => BankInfoScreen(),
    RouteNames.customerSupportScreen: (context) => CustomerSupportScreen(),
    RouteNames.createPostScreen: (context) => CreatePostScreen(),
    RouteNames.editProfileScreen: (context) => EditProfileScreen(),
    RouteNames.location: (context) => Location(),
    RouteNames.confirmPayment: (context) => ConfirmPayment(),
    RouteNames.paymentSuccessScreen: (context) => PaymentSuccessScreen(),
    RouteNames.jobDetailsScreen: (context) => JobDetailsScreen(),
    RouteNames.seeLemurWorkScreen: (context) => SeeLemurWorkScreen(),
    RouteNames.mowingCompletedScreen: (context) => MowingCompletedScreen(),
    RouteNames.refundScreen: (context) => RefundScreen(),
    RouteNames.lemur_rebook_service: (context) => RebookService(),
    RouteNames.aboutAppScreen: (context) => AboutAppScreen(),
    RouteNames.appDesignedByScreen: (context) => AppDesignedByScreen(),
    RouteNames.notificationScreen: (context) => NotificationScreen(),
    RouteNames.ownerBankInfoScreen: (context) => OwnerBankInfoScreen(),
    RouteNames.ownerCardInfoScreen: (context) => OwnerCardInfoScreen(),
   // RouteNames.appDesignedByScreen: (context) => AppDesignedByScreen(),
    RouteNames.appDesignedByScreen: (context) => AppDesignedByScreen(),
    //RouteNames.appDesignedByScreen: (context) => AppDesignedByScreen(),
    RouteNames.jobStatusScreen : (context) => JobStatusScreen(),
   // RouteNames.appDesignedByScreen: (context) => AppDesignedByScreen(),
    RouteNames.editPostScreen: (context) => EditPostScreen(),
    RouteNames.forgotPasswordOtpScreen: (context) => OtpInputForgotPassword(),
    RouteNames.earningScreen: (context) => LemurEarningScreen(),

  };
}
