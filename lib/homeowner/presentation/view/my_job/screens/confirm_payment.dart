import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:lawn_lemur/cors/services/user_email_storage.dart';
import 'package:provider/provider.dart';
import '../../../../../cors/routes/route_names.dart';
import '../../../../../cors/services/stripe_service.dart';
import '../../../../../cors/services/user_id_storage.dart';
import '../../../../../cors/theme/app_colors.dart';
import '../../../viewmodels/my_job/pending_jobs/my_jobs_provider_home_owner.dart';
import '../../../viewmodels/stripe_payment/apply_voucher_provider.dart';
import '../../../viewmodels/stripe_payment/stripe_payment_provider.dart';
import '../../widgets/custom_app_bar.dart';
import '../widgets/confirm_payment_job_card.dart';
import '../widgets/payment_summary_card.dart';

class ConfirmPayment extends StatelessWidget {
  const ConfirmPayment({super.key});
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => StripePaymentProvider(),
      child: const ConfirmPaymentContent(),
    );
  }
}

class ConfirmPaymentContent extends StatelessWidget {
  const ConfirmPaymentContent({super.key});

  @override
  Widget build(BuildContext context) {
    final userIdStorage = UserIdStorage();
    final TextEditingController _voucherController = TextEditingController();

    return FutureBuilder<String?>(
      future: userIdStorage.getUserId(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        if (snapshot.hasError) {
          return Center(child: Text('Error: ${snapshot.error}'));
        }

        final String? userId = snapshot.data;
        if (userId == null || userId.isEmpty) {
          return const Center(
            child: Text("User ID is missing. Please login again."),
          );
        }

        final jobProvider = Provider.of<MyJobsProviderHomeOwner>(context);
        final appointmentData = jobProvider.singleAppointmentData?.data;

        final voucherProvider = Provider.of<ApplyVoucherProvider>(context);

        final String jobId = appointmentData?.sId ?? 'N/A';
        final String image =
            appointmentData?.serviceId?.lawncoverphoto ?? 'N/A';
        final String address =
            appointmentData?.serviceId?.address ?? 'No address';
        final double jobPrice = appointmentData?.price ?? 0.0;
        final double discount =
            voucherProvider.voucherModel?.discountAmount ?? 0.0;
        final double total =
            voucherProvider.voucherModel?.discountedPrice ?? jobPrice;

        return Scaffold(
          appBar: CustomAppBar(title: "Confirm Payment", showBackButton: true),
          backgroundColor: Colors.white,
          body:
              jobProvider.isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : SafeArea(
                    child: SingleChildScrollView(
                      padding: EdgeInsets.all(16.w),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (jobProvider.errorMessage != null)
                            Padding(
                              padding: EdgeInsets.only(bottom: 8.h),
                              child: Text(
                                jobProvider.errorMessage!,
                                style: TextStyle(
                                  color: Colors.red,
                                  fontSize: 12.sp,
                                ),
                              ),
                            ),
                          ConfirmPaymentJobCard(
                            imageUrl:
                                image ??
                                "https://picsum.photos/200/200?random=99",
                            jobId: jobId,
                            address: address,
                            price: jobPrice,
                          ),
                          SizedBox(height: 16.h),
                          RichText(
                            text: TextSpan(
                              text: "Enter voucher ",
                              style: TextStyle(
                                fontSize: 18.sp,
                                fontWeight: FontWeight.w600,
                                color: AppColors.textPrimary,
                              ),
                              children: [
                                TextSpan(
                                  text: "(Optional)",
                                  style: TextStyle(
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w400,
                                    color: AppColors.textSecondary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: 8.h),
                          Row(
                            children: [
                              Expanded(
                                child: Container(
                                  height: 44.h,
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 12.w,
                                  ),
                                  decoration: BoxDecoration(
                                    color: AppColors.white,
                                    borderRadius: BorderRadius.circular(10.r),
                                    border: Border.all(
                                      color: AppColors.borderGray,
                                    ),
                                  ),
                                  child: Center(
                                    child: TextField(
                                      controller: _voucherController,
                                      style: TextStyle(fontSize: 14.sp),
                                      decoration: InputDecoration(
                                        border: InputBorder.none,
                                        hintText: "Enter voucher code",
                                        hintStyle: TextStyle(
                                          fontSize: 14.sp,
                                          color: AppColors.textGray.withAlpha(
                                            150,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(width: 10.w),
                              SizedBox(
                                height: 44.h,
                                width: 128.w,
                                child: ElevatedButton(
                                  onPressed: () {
                                    final voucherCode =
                                        _voucherController.text.trim();
                                    if (voucherCode.isNotEmpty) {
                                      debugPrint(
                                        "Voucher Code and Job ID: $voucherCode $jobId",
                                      );
                                      voucherProvider.applyVoucher(
                                        voucherCode,
                                        jobId,
                                      );
                                    } else {
                                      ScaffoldMessenger.of(
                                        context,
                                      ).showSnackBar(
                                        const SnackBar(
                                          content: Text(
                                            "Please enter a voucher code.",
                                          ),
                                          backgroundColor: Colors.orange,
                                        ),
                                      );
                                    }
                                  },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: AppColors.textBlue,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(10.r),
                                    ),
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 20.w,
                                    ),
                                  ),
                                  child: Text(
                                    "APPLY",
                                    style: TextStyle(
                                      fontSize: 13.sp,
                                      color: AppColors.white,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 16.h),
                          PaymentSummaryCard(
                            jobPrice: jobPrice,
                            discount: discount,
                            total: total,
                          ),
                          SizedBox(height: 16.h),
                          CardFormField(
                            style: CardFormStyle(
                              borderRadius: 15,
                              backgroundColor: Colors.white,
                              textColor: Colors.black,
                              borderColor: Colors.blue,
                              cursorColor: Colors.blue,
                              textErrorColor: Colors.red,
                              placeholderColor: Colors.grey,
                            ),
                          ),
                          SizedBox(height: 24.h),
                          Consumer<StripePaymentProvider>(
                            builder: (
                              BuildContext context,
                              provider,
                              Widget? child,
                            ) {
                              return SizedBox(
                                width: double.infinity,
                                height: 48,
                                child: ElevatedButton(
                                  onPressed:
                                      provider.isLoading
                                          ? null // disable while loading
                                          : () async {
                                            String? email =
                                                await UserEmailStorage.getUserEmail();
                                            if (email == null ||
                                                email.isEmpty) {
                                              ScaffoldMessenger.of(
                                                context,
                                              ).showSnackBar(
                                                const SnackBar(
                                                  content: Text(
                                                    "Email is missing. Please login again.",
                                                  ),
                                                  backgroundColor: Colors.red,
                                                ),
                                              );
                                              return;
                                            }
                                            try {
                                              String? paymentMethodId =
                                                  await StripeServices.instance
                                                      .createPaymentMethod(
                                                        email: email,
                                                      );

                                              if (paymentMethodId != null) {
                                                await Provider.of<
                                                  StripePaymentProvider
                                                >(
                                                  context,
                                                  listen: false,
                                                ).stripePayment(
                                                  email,
                                                  paymentMethodId,
                                                  jobId,
                                                  total,
                                                  "usd",
                                                  userId,
                                                );
                                                if (context.mounted) {
                                                  Navigator.pushNamed(
                                                    context,
                                                    RouteNames
                                                        .paymentSuccessScreen,
                                                  );
                                                }
                                              } else {
                                                ScaffoldMessenger.of(
                                                  context,
                                                ).showSnackBar(
                                                  const SnackBar(
                                                    content: Text(
                                                      "Failed to create payment method.",
                                                    ),
                                                    backgroundColor: Colors.red,
                                                  ),
                                                );
                                              }
                                            } catch (e) {
                                              ScaffoldMessenger.of(
                                                context,
                                              ).showSnackBar(
                                                SnackBar(
                                                  content: Text(
                                                    "Error creating payment method: $e",
                                                  ),
                                                  backgroundColor: Colors.red,
                                                ),
                                              );
                                            }
                                          },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: AppColors.buttonColor,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                  ),
                                  child:
                                      provider.isLoading
                                          ? SizedBox(
                                            width: 20,
                                            height: 20,
                                            child: CircularProgressIndicator(
                                              strokeWidth: 2,
                                              color: Colors.white,
                                            ),
                                          )
                                          : Text(
                                            "Confirm & Pay",
                                            style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 14.sp,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
        );
      },
    );
  }
}
