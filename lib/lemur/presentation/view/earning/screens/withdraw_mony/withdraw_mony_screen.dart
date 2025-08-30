import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lawn_lemur/cors/services/user_type_storage.dart';
import 'package:provider/provider.dart';

import 'package:lawn_lemur/homeowner/presentation/view/widgets/primary_button.dart';
import 'package:lawn_lemur/lemur/presentation/view/earning/screens/withdraw_mony/widget/total_amount_card.dart';
import '../../../../../../cors/services/stripe_account_id_storage.dart';
import '../../../../../../cors/routes/route_names.dart';
import '../../../../../../homeowner/presentation/viewmodels/check_user/check_user_viewmodel.dart';
import '../../../../../../homeowner/presentation/viewmodels/stripe_payment/stripe_connect_provider.dart';
import '../../../../viewmodels/withdraw_money/withdraw_money_viewmodel.dart';

class WithdrawMoneyScreen extends StatefulWidget {
  const WithdrawMoneyScreen({super.key});

  @override
  State<WithdrawMoneyScreen> createState() => _WithdrawMoneyScreenState();
}

class _WithdrawMoneyScreenState extends State<WithdrawMoneyScreen> {
  String? stripeAccountId;
  final TextEditingController _amountController = TextEditingController();
  String userType = "";

  @override
  void initState() {
    super.initState();
    _loadUserType();
    _refreshStripeInfo();
  }

  Future<void> _loadUserType() async {
    final storedUserType = await UserTypeStorage().getUserType();
    setState(() {
      userType = storedUserType ?? "";
    });
    _refreshStripeInfo();
  }

  Future<void> _refreshStripeInfo() async {
    await Provider.of<CheckUserViewModel>(context, listen: false).checkUser();
    final id = await StripeAccountIdStorage().getStripeAccountId();
    setState(() => stripeAccountId = id);
  }

  void _onConfirmPressed() async {
    final vm = Provider.of<WithdrawMoneyViewModel>(context, listen: false);
    final parsedAmount = double.tryParse(_amountController.text.trim()) ?? 0.0;

    if (parsedAmount <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Please enter a valid amount.")),
      );
      return;
    }

    await vm.withdrawMoney(context, parsedAmount);
    if (vm.error != null) {
      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: Text("Error"),
          content: Text(vm.error!),
          actions: [
            TextButton(
              onPressed: () {
                vm.clear();
                Navigator.pop(context);
              },
              child: const Text("OK"),
            ),
          ],
        ),
      );
    } else {
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (BuildContext context) {
          return AlertDialog(
            backgroundColor: Colors.white,
            actions: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(height: 20.h),
                  Image.asset(
                    'assets/images/success.png',
                    height: 109.h,
                    width: 109.w,
                  ),
                  SizedBox(height: 20.h),
                  Text(
                    vm.message ?? "Withdrawal Successful",
                    style: TextStyle(
                      fontSize: 22.sp,
                      fontWeight: FontWeight.w600,
                      color: Color(0xff070707),
                    ),
                  ),
                  SizedBox(height: 12.h),
                  Text(
                    "Transfer ID: ${vm.transferId}",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w400,
                      color: Color(0xff777980),
                    ),
                  ),
                  SizedBox(height: 20.h),
                  SizedBox(
                    width: MediaQuery.of(context).size.width * 0.8,
                    child: PrimaryButton(
                      text: "Done",
                      backgroundColor: Color(0xff007AFF),
                      onPressed: () {
                        vm.clear();

                        debugPrint("user type: ${userType}");

                        if(userType=="user")
                          {
                            Navigator.pushNamed(
                              context,
                              RouteNames.parentScreens,
                            );
                          }
                        else
                          {
                            Navigator.pushNamed(
                              context,
                              RouteNames.lemur_parentScreens,
                            );
                          }

                      },
                    ),
                  ),
                ],
              ),
            ],
          );
        },
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final stripeProvider = Provider.of<StripeConnectProvider>(context);
    final checkUser = Provider.of<CheckUserViewModel>(context);
    final vm = Provider.of<WithdrawMoneyViewModel>(context);

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        surfaceTintColor: Colors.transparent,
        title: Text(
          "Withdraw Money",
          style: TextStyle(
            color: const Color(0xff070707),
            fontSize: 18.sp,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TotalAmountCard(controller: _amountController),
                  SizedBox(height: 30.h),
                  Text(
                    "Withdraw to Bank",
                    style: TextStyle(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w600,
                      color: const Color(0xff070707),
                    ),
                  ),
                  SizedBox(height: 16.h),
                  if (checkUser.isLoading)
                    const Center(child: CircularProgressIndicator())
                  else if (stripeAccountId?.isNotEmpty == true) ...[
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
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
                        ? const Center(child: CircularProgressIndicator())
                        : PrimaryButton(
                      text: "Connect Stripe Account",
                      onPressed: () async {
                        await stripeProvider.connectStripeAccount(context);
                        await _refreshStripeInfo();
                      },
                    ),
                    SizedBox(height: 20.h),
                  ],
                  SizedBox(height: 30.h),
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 10.h),
                    child: SizedBox(
                      width: MediaQuery.of(context).size.width * 0.9,
                      child: vm.isLoading
                          ? const Center(child: CircularProgressIndicator())
                          : PrimaryButton(
                        text: "Confirm Withdraw",
                        onPressed: () {
                          if (stripeAccountId?.isNotEmpty ?? false) {
                            _onConfirmPressed();
                          }
                        },

                      ),
                    ),
                  ),
                  if (vm.error != null)
                    Padding(
                      padding: EdgeInsets.symmetric(vertical: 8.h),
                      child: Text(
                        vm.error!,
                        style: TextStyle(color: Colors.red),
                      ),
                    ),
                ],
              ),
            ),
          ),
          SizedBox(height: 20.h),
        ],
      ),
    );
  }
}
