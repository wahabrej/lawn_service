class ApiEndpoints {
  ApiEndpoints._();

  static const String baseUrl = 'https://38ad21c0133e.ngrok-free.app';

  static const String register = '/api/users/register';
  static const String google_auth = '${baseUrl}/api/users/google/login';

  static const String verifyEmailWithOtp =
      '${baseUrl}/api/users/varify-emeil-with-otp';

  // User
  static const String getUser = '/user';
  static const String updateUser = '/user/update';

  //homewoner
  static String create_job_post(userId) =>
      '${baseUrl}/api/services/create-service/${userId}';
  static const String stripe_payment =
      '${baseUrl}/api/payments/create-customer';

  static String appointment_confirm_with_pay(String appointmentId) =>
      '${baseUrl}/api/appointment/appointment-payment/$appointmentId';

  static const String get_all_pending_request =
      '${baseUrl}/api/services/pending-request-services';
  static String accept_pending_request(serviceId, workerId) =>
      '${baseUrl}/api/appointment/create-appointment/${serviceId}/${workerId}';
  static String single_appointment_data_homeowner(appointmentId) =>
      '${baseUrl}/api/appointment/mower-one-appointment/${appointmentId}';

  static const all_appointment_job_compeleted =
      '${baseUrl}/api/appointment/all-progress-appointment';
  static const one_mower_all_services =
      '${baseUrl}/api/services/one-user-all-services';

  static String mower_create_rebook_request(serviceId, workerId) =>
      '${baseUrl}/api/rebook/create-rebook/${serviceId}/${workerId}';

  static String mower_accept_reject_list(rebookId) =>
      '${baseUrl}/api/rebook/rebook-request-update/${rebookId}';

  static const mower_rebook_pending_or_payable =
      '${baseUrl}/api/rebook/all-rebook-list';

  static const mower_voucher_apply = '${baseUrl}/api/appointment/apply-voucher';

  static String homeowner_job_complete_accept(appointmentId) =>
      '${baseUrl}/api/appointment/mower-appointment-accept/${appointmentId}';

  static String mower_give_review_lemur(appointmentId, workerId) =>
      '${baseUrl}/api/reviews/create-review/${appointmentId}/${workerId}';

  static  mower_all_review_list(workerId) =>
      '${baseUrl}/api/reviews/one-mower-all-reviews/${workerId}';

  static String single_service_all_review(serviceId) =>
      '${baseUrl}/api/reviews/all-unique-service-reviews/${serviceId}';

  static const get_all_promoCode_lemur =
      '${baseUrl}/api/promocode/get-all-promocodes';

  //lawn services

  static const lemur_login = '${baseUrl}/api/users/login';
  static const get_all_lawn_services = '/api/services/get-all-service';

  static const get_all_job = '${baseUrl}/api/services/get-all-service';

  static const createJobPost = '${baseUrl}/api/services/create-service';

  static const all_Pending_request_lemur =
      '${baseUrl}/api/services/pending-all-services';

  static const all_confirm_appointment_lemur =
      '${baseUrl}/api/appointment/all-appointments';

  static set_lemur_profile(userId) =>
      '${baseUrl}/api/users/update-profile/${userId}';
  static request_for_job(serviceId) =>
      '${baseUrl}/api/services/job-request/${serviceId}';

  static lemur_current_stage(appointmentId) =>
      '${baseUrl}/api/appointment/update-appointment/${appointmentId}';

  static const lemur_all_rebook_list =
      '${baseUrl}/api/rebook/all-rebook-request-list';

  static lemur_rebook_accept_request(rebookId) =>
      '${baseUrl}/api/rebook/rebook-request-update/${rebookId}';

  static lemur_give_review(appointmentId) =>
      '${baseUrl}/api/reviews/create-review-on-mower/${appointmentId}';

  static get_all_review_lemur(workerId) =>
      '${baseUrl}/api/reviews/all-reviews/${workerId}';
  static get_one_service(jobId) =>
      '${baseUrl}/api/services/get-one-service/${jobId}';

  static one_mour_all_review(mourId) =>
      '${baseUrl}/api/reviews/one-mower-all-reviews/${mourId}';

  static getMowerDetail(mowerId) =>
      '${baseUrl}/api/users/one-user-details/${mowerId}';
}
