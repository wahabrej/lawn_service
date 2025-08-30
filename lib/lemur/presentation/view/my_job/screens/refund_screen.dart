import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../widgets/custom_app_bar.dart';
import '../widgets/refund_ddditional_info_form.dart';
import '../widgets/refund_reason_selector.dart';

class RefundScreen extends StatelessWidget {
  const RefundScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: "Refund Request", showBackButton: true),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(16.0),
          child: Column(
            children: [
              RefundReasonSelector(
                onReasonSelected: (reason) {
                  // Handle selection logic
                  print('Selected refund reason: $reason');
                },
              ),
              SizedBox(height: 20),
              RefundAdditionalInfoForm(),

            ],
          ),
        ),
      ),
    );
  }
}
