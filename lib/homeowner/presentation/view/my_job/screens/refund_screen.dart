import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../../cors/theme/app_colors.dart';
import '../../../viewmodels/refund/refund_request_provider.dart';
import '../../widgets/custom_app_bar.dart';
import '../../widgets/primary_button.dart';
import '../widgets/refund_ddditional_info_form.dart' show RefundAdditionalInfoForm;
import '../widgets/refund_reason_selector.dart';

class RefundScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final refundProvider = context.watch<RefundRequestProvider>();

    return Scaffold(
      appBar: CustomAppBar(title: "Refund Request", showBackButton: true),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            RefundReasonSelector(
              onReasonSelected: (reason) {
                refundProvider.setReason(reason);
              },
              selectedReason: refundProvider.reason,
            ),
            const SizedBox(height: 20),
            RefundAdditionalInfoForm(),
            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              height: 48,
              child: PrimaryButton(
                text: "Request Refund",
                backgroundColor: AppColors.buttonColorBlue,
                onPressed: () async {
                  try {
                    final resp = await refundProvider.submitRefund();
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(resp?.message ?? "Refund requested")),
                    );
                    Navigator.of(context).pop();
                  } catch (e) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("You have already sent a refund request for this")),
                    );
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
