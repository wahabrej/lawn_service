import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import 'package:lawn_lemur/homeowner/presentation/view/widgets/primary_button.dart';
import '../../../../../../cors/services/stripe_account_id_storage.dart';
import '../../../../../../homeowner/presentation/viewmodels/check_user/check_user_viewmodel.dart';
import '../../../../../../homeowner/presentation/viewmodels/stripe_payment/stripe_connect_provider.dart';

class LemurCardInfoScreen extends StatefulWidget {
  const LemurCardInfoScreen({super.key});

  @override
  State<LemurCardInfoScreen> createState() => _BankDetailsScreenState();
}

class _BankDetailsScreenState extends State<LemurCardInfoScreen> {
  String? stripeAccountId;

  @override
  void initState() {
    super.initState();
    _refreshStripeInfo();
  }

  Future<void> _refreshStripeInfo() async {
    final checkUserViewModel =
    Provider.of<CheckUserViewModel>(context, listen: false);
    await checkUserViewModel.checkUser();
    final stripeId = await StripeAccountIdStorage().getStripeAccountId();
    setState(() {
      stripeAccountId = stripeId;
    });
  }

  @override
  Widget build(BuildContext context) {
    final stripeProvider = Provider.of<StripeConnectProvider>(context);
    final checkUserProvider = Provider.of<CheckUserViewModel>(context);

    return Scaffold(
      appBar: AppBar(
        surfaceTintColor: Colors.transparent,
        backgroundColor: Colors.white,
        elevation: 2,
        leading: BackButton(color: Colors.black),
        title: const Text(
          'Stripe Connection',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
      ),
      body: (checkUserProvider.isLoading)
          ? const Center(child: CircularProgressIndicator())
          : LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight),
              child: IntrinsicHeight(
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 20.w,
                    vertical: 16.h,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (stripeAccountId != null &&
                          stripeAccountId!.isNotEmpty) ...[
                        Container(
                          padding: EdgeInsets.symmetric(
                              horizontal: 16.w, vertical: 12.h),
                          decoration: BoxDecoration(
                            color: Colors.green.shade100,
                            borderRadius: BorderRadius.circular(12.r),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black12,
                                offset: Offset(2, 4),
                                blurRadius: 6,
                              )
                            ],
                          ),
                          child: Row(
                            children: [
                              Icon(Icons.check_circle, color: Colors.green),
                              SizedBox(width: 10.w),
                              Expanded(
                                child: Text(
                                  'Connected Bank: $stripeAccountId',
                                  style: TextStyle(
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w500,
                                    color: Colors.green.shade700,
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                  maxLines: 1,
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 20.h),
                      ] else ...[
                        stripeProvider.isLoading
                            ? const Center(
                            child: CircularProgressIndicator())
                            : PrimaryButton(
                          text: "Connect Stripe Account",
                          onPressed: () async {
                            await Provider.of<StripeConnectProvider>(
                                context,
                                listen: false)
                                .connectStripeAccount(context);
                            await _refreshStripeInfo();
                          },
                        ),
                        SizedBox(height: 20.h),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
