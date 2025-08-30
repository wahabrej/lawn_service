import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import '../../../../cors/routes/route_names.dart';
import '../../../../cors/theme/app_colors.dart';
import '../../../../lemur/presentation/view/earning/widget/total_balance_card.dart';
import '../../../../homeowner/presentation/view/widgets/primary_button.dart';
import '../../viewmodels/recent_payout/recent_payouts_view_model.dart';
import '../../viewmodels/total_balance/total_balance_provider.dart';

class LemurEarningScreen extends StatefulWidget {
  const LemurEarningScreen({super.key});

  @override
  State<LemurEarningScreen> createState() => _LemurEarningScreenState();
}

class _LemurEarningScreenState extends State<LemurEarningScreen> {
  @override
  void initState() {
    super.initState();
    debugPrint("InitState: Calling fetch methods...");
    Future.microtask(() {
      Provider.of<TotalBalanceViewModel>(context, listen: false).fetchBalance();
      Provider.of<RecentPayoutsViewModel>(context, listen: false).fetchRecentPayouts();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text(
          "My Earnings",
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
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
        child: Column(
          children: [
            const TotalBalanceCard(),
            SizedBox(height: 30.h),
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Recent Payouts",
                style: TextStyle(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xff070707),
                ),
              ),
            ),
            SizedBox(height: 16.h),
            Expanded(
              child: Consumer<RecentPayoutsViewModel>(
                builder: (context, payoutVM, _) {
                  debugPrint("Consumer: isLoading=${payoutVM.isLoading}, payoutsCount=${payoutVM.payouts.length}");

                  if (payoutVM.isLoading) {
                    return Center(
                      child: LoadingAnimationWidget.staggeredDotsWave(
                        color: AppColors.buttonColor, // Match theme
                        size: 40.w,
                      ),
                    );
                  }

                  if (payoutVM.payouts.isEmpty) {
                    debugPrint("Consumer: payouts list is empty");
                    return Center(
                      child: Text(
                        "No payouts found.",
                        style: TextStyle(fontSize: 14.sp),
                      ),
                    );
                  }

                  return ListView.builder(
                    itemCount: payoutVM.payouts.length,
                    itemBuilder: (context, index) {
                      final payout = payoutVM.payouts[index];
                      final amount = (payout.amount ?? 0) / 100;
                      final date = payout.createdAt != null
                          ? DateTime.tryParse(payout.createdAt!)
                          ?.toLocal()
                          .toString()
                          .split(' ')
                          .first ??
                          'N/A'
                          : 'N/A';

                      return Container(
                        margin: EdgeInsets.only(bottom: 12.h),
                        padding: EdgeInsets.symmetric(
                          horizontal: 16.w,
                          vertical: 14.h,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.transparent,
                          borderRadius: BorderRadius.circular(8.r),
                          border: Border.all(color: AppColors.borderGray),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "\$${amount.toStringAsFixed(2)}",
                              style: TextStyle(
                                fontSize: 14.sp,
                                fontWeight: FontWeight.bold,
                                color: const Color(0xff299C46),
                              ),
                            ),
                            Text(
                              date,
                              style: TextStyle(
                                fontSize: 14.sp,
                                color: Colors.black87,
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  );
                },
              ),
            ),
            PrimaryButton(
              text: "Withdraw",
              onPressed: () {
                Navigator.pushNamed(context, RouteNames.withdrawMonyScreen);
              },
            ),
          ],
        ),
      ),
    );
  }
}