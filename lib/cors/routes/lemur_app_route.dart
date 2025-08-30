import 'package:flutter/material.dart';
import 'package:lawn_lemur/lemur/presentation/view/profile/edit_profile/screen/edit_profile_screen_lemur.dart';
import '../../homeowner/presentation/view/auth/components/login/login_screen.dart';
import '../../homeowner/presentation/view/profile/review/review_screen.dart';
import '../../homeowner/presentation/view/profile_setup/screen/add_card_screen.dart';
import '../../homeowner/presentation/view/profile_setup/screen/add_lawn_photo_screen.dart';
import '../../homeowner/presentation/view/profile_setup/screen/address_input_screen.dart';
import '../../homeowner/presentation/view/profile_setup/screen/profile_setup_screen.dart';
import '../../lemur/presentation/view/auth/components/account_create_complete/account_create_complete.dart';
import '../../lemur/presentation/view/auth/components/create_account/register_screen.dart';
import '../../lemur/presentation/view/auth/components/equepment_verification/equipment_verification.dart';
import '../../lemur/presentation/view/auth/components/login/components/confirm_otp/confirm_otp_screen.dart';
import '../../lemur/presentation/view/auth/components/login/components/reset_password/reset_password_screen.dart';
import '../../lemur/presentation/view/auth/components/login/components/send_otp/verify_otp_screen.dart';
import '../../lemur/presentation/view/auth/components/login/login_screen.dart';
import '../../lemur/presentation/view/auth/components/otp_screen/otp_screen_lemur.dart';
import '../../lemur/presentation/view/create_job_post/create_job_post_screen.dart';
import '../../lemur/presentation/view/earning/lemur_earning_screen.dart';
import '../../lemur/presentation/view/earning/screens/withdraw_mony/withdraw_mony_screen.dart';
import '../../lemur/presentation/view/home/job_details/job_details_screen.dart';
import '../../lemur/presentation/view/home/job_details/mour_review.dart';
import '../../lemur/presentation/view/home/job_profile_detail/job_profile_detail_screen.dart';
import '../../lemur/presentation/view/location/location.dart';
import '../../lemur/presentation/view/my_job/screens/ShowLocation.dart';
import '../../lemur/presentation/view/my_job/screens/before_loan_photo_screen.dart';
import '../../lemur/presentation/view/my_job/screens/confirm_payment.dart';
import '../../lemur/presentation/view/my_job/screens/job_complete_old_lemur_screen.dart';
import '../../lemur/presentation/view/my_job/screens/job_complete_screen.dart';
import '../../lemur/presentation/view/my_job/screens/jobs_details_lemur_screen.dart';
import '../../lemur/presentation/view/my_job/screens/mowing_completed_screen.dart';
import '../../lemur/presentation/view/my_job/screens/my_jobs_screen.dart';
import '../../lemur/presentation/view/my_job/screens/payment_success_screen.dart';
import '../../lemur/presentation/view/my_job/screens/refund_screen.dart';
import '../../lemur/presentation/view/my_job/screens/see_lemur_work_screen.dart';
import '../../lemur/presentation/view/my_job/screens/working_progress_screen.dart';
import '../../lemur/presentation/view/navigation/bottom_nav_screen.dart';
import '../../lemur/presentation/view/profile/bank_info/bank_info_screen.dart';
import '../../lemur/presentation/view/profile/customer_support/customer_support_screen.dart';
import '../../lemur/presentation/view/profile/favorite_lemur/favorite_lemur_screen.dart';
import '../../lemur/presentation/view/profile/invite_friend/invite_friend_screen.dart';
import '../../lemur/presentation/view/profile/lemur_about_the_app/lemur_about_the_app.dart';
import '../../lemur/presentation/view/profile/profile_screen.dart';
import '../../lemur/presentation/view/profile/reliability_score/reliability_score_screen.dart';
import '../../lemur/presentation/view/profile/review/review_screen.dart';
import '../../lemur/presentation/view/profile/voucher/voucher_screen.dart';
import '../../lemur/presentation/view/profile/wallet/screens/lemur_bank_info_screen.dart';
import '../../lemur/presentation/view/profile/wallet/screens/lemur_card_info_screen.dart';
import '../../lemur/presentation/view/profile/wallet/wallet_screen.dart';
import '../../lemur/presentation/view/profile/widget/voucher_card.dart';

import '../../lemur/presentation/view/profile_setup1/screen/add_bio_screen.dart';
import '../../lemur/presentation/view/profile_setup_lemure/screen/multi_step_screen_lemur.dart';
import '../../views/choose_account.dart';
import '../../views/splash_screen/splash_screen.dart';
import '../../views/splash_screen/term_and_condition.dart';
import 'route_names.dart';

class LemurAppRoute {
  //static const String initialRoute = RouteNames.splashScreen;

  static final Map<String, WidgetBuilder> routes = {
    RouteNames.lemur_profileSetup: (context) => const ProfileSetup(),
    RouteNames.lemur_addressInputScreen:
        (context) => const AddressInputScreen(),
    RouteNames.lemur_addLawnPhotoScreen:
        (context) => const AddLawnPhotoScreen(),
    RouteNames.multiStepScreenLemur:
        (context) => const MultiStepScreenLemur(),
    RouteNames.lemur_addCardScreen: (context) => const AddCardScreen(),
    RouteNames.lemur_splashScreen: (context) => const SplashScreen(),
    RouteNames.lemur_loginScreen: (context) => LemurLoginScreen(),
    RouteNames.lemur_chooseAccount: (context) => const ChooseAccount(),
    RouteNames.lemur_registerScreen: (context) => RegisterScreen(),
    RouteNames.otpScreenLemur: (context) => OtpScreenLemur(),
    RouteNames.lemur_accountCreateComplete:
        (context) => AccountCreateComplete(),
    RouteNames.lemur_verifyOtpScreen: (context) => VerifyOtpScreen(),
    RouteNames.lemur_confirmOtpScreen: (context) => ConfirmOtpScreen(),
    RouteNames.lemur_resetPasswordScreen: (context) => ResetPasswordScreen(),
    RouteNames.lemur_parentScreens: (context) => LemurParentScreen(),
    RouteNames.lemur_myJobsScreen: (context) => MyJobsScreen(),
    RouteNames.lemur_profileScreen: (context) => ProfileScreen(),
    RouteNames.lemur_jobProfileDetailScreen:
        (context) => JobProfileDetailScreen(),
    RouteNames.lemur_voucherCard: (context) => VoucherCard(),
    RouteNames.lemur_voucherScreen: (context) => VoucherScreen(),
    RouteNames.lemur_reviewScreen: (context) => ReviewScreen(),
    RouteNames.lemur_favoriteLemurScreen: (context) => FavoriteLemurScreen(),
    RouteNames.lemur_inviteFriendScreen: (context) => InviteFriendScreen(),
    RouteNames.lemur_bankInfoScreen: (context) => BankInfoScreen(),
    RouteNames.lemur_customerSupportScreen:
        (context) => CustomerSupportScreen(),
    //RouteNames.lemur_createPostScreen: (context) => CreatePostScreen(),
    RouteNames.editProfileScreenLemur: (context) => EditProfileScreenLemur(),
    RouteNames.lemur_location: (context) => Location(),
    RouteNames.lemur_confirmPayment: (context) => ConfirmPayment(),
    RouteNames.lemur_paymentSuccessScreen: (context) => PaymentSuccessScreen(),
    RouteNames.lemur_jobDetailsScreen: (context) => JobDetailsScreen(),
    RouteNames.lemur_seeLemurWorkScreen: (context) => SeeLemurWorkScreen(),
    RouteNames.lemur_mowingCompletedScreen:
        (context) => MowingCompletedScreen(),
    RouteNames.lemur_refundScreen: (context) => RefundScreen(),
    RouteNames.lemur_earningScreen: (context) => LemurEarningScreen(),
    RouteNames.withdrawMonyScreen: (context) => WithdrawMoneyScreen(),
    RouteNames.walletScreen: (context) => WalletScreen(),
    RouteNames.reliabilityScoreScreen: (context) => ReliabilityScoreScreen(),
    RouteNames.customerSupportScreenForLemur:
        (context) => CustomerSupportScreen(),
    RouteNames.showLocation: (context) => ShowLocation(),
    RouteNames.jobCompleteScreen:
        (context) => JobCompleteScreen(),
    RouteNames.jobCompleteOldLemurScreen:
        (context) => JobCompleteOldLemurScreen(),
    RouteNames.jobsDetailsLemurScreen:
        (context) => JobsDetailsLemurScreen(),
    RouteNames.workingProgressScreen:
        (context) => WorkingProgressScreen(),
    RouteNames.beforeLoanPhotoScreen:
        (context) => BeforeLoanPhotoScreen(),
    RouteNames.lemurAboutTheApp:
        (context) => LemurAboutTheApp(),
    RouteNames.lemurBankInfoScreen:
        (context) => LemurBankInfoScreen(),
    RouteNames.lemurCardInfoScreen:
        (context) => LemurCardInfoScreen(),
    RouteNames.termAndCondition:
        (context) => TermAndCondition(),
    RouteNames.equipmentVerification:
        (context) => EquipmentVerification(),
    RouteNames.addBioScreen:
        (context) => AddBioScreen(),
    RouteNames.mourReview:
        (context) => MourReview(),
  };
}
