import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import '../../../../../cors/routes/route_names.dart';
import '../../../../../cors/theme/app_colors.dart';
import '../../../viewmodels/my_job/payment_method_provider.dart';
import '../../widgets/custom_app_bar.dart';
import '../../widgets/primary_button.dart';
import '../widgets/confirm_payment_job_card.dart';
import '../widgets/payment_method_selector.dart';
import '../widgets/payment_summary_card.dart';
import '../widgets/voucher_input.dart';

class ConfirmPayment extends StatelessWidget {
  const ConfirmPayment({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => PaymentMethodProvider("mastercard"),
      child: const ConfirmPaymentContent(),
    );
  }
}

class ConfirmPaymentContent extends StatelessWidget {
  const ConfirmPaymentContent({super.key});

  @override
  Widget build(BuildContext context) {
    final TextEditingController _voucherController = TextEditingController();

    final List<PaymentMethod> methods = [
      PaymentMethod(
        id: "mastercard",
        logoPath: "assets/icons/mastercard.png",
        cardNumber: "3423",
        expiry: "12/25",
      ),
      PaymentMethod(
        id: "google",
        logoPath: "assets/icons/google.png",
        cardNumber: "3423",
        expiry: "12/25",
      ),
      PaymentMethod(
        id: "apple",
        logoPath: "assets/icons/apple.png",
        cardNumber: "3423",
        expiry: "12/25",
      ),
    ];

    return Scaffold(
      appBar: CustomAppBar(title: "Confirm Payment", showBackButton: true),
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(16.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// Job summary card
              ConfirmPaymentJobCard(
                imageUrl: "https://picsum.photos/200/200?random=99",
                jobId: "1234",
                address: "421 Lakeview Drive, LA",
                price: 35.0,
              ),
              SizedBox(height: 16.h),

              /// Voucher input
              VoucherInput(
                controller: _voucherController,
                onApply: () {
                  print("Voucher applied: ${_voucherController.text}");
                },
              ),
              SizedBox(height: 16.h),

              /// Payment summary
              PaymentSummaryCard(jobPrice: 35, discount: 10, total: 25),
              SizedBox(height: 16.h),

              /// Payment method selection (uses Provider)
              PaymentMethodSelector(methods: methods),

              SizedBox(height: 30.h),
              PrimaryButton(text: "Confirm & Pay", onPressed: () {
                Navigator.pushNamed(context, RouteNames.lemur_paymentSuccessScreen);
              }),
            ],
          ),
        ),
      ),
    );
  }
}
