import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:lawn_lemur/lemur/presentation/view/profile/reliability_score/widget/progress_card.dart';
import 'package:lawn_lemur/lemur/presentation/view/profile/reliability_score/widget/score_card.dart';

import '../../../../../cors/constants/api_endpoints.dart';
import '../../../../../homeowner/presentation/viewmodels/check_user/check_user_viewmodel.dart';

class ReliabilityScoreScreen extends StatefulWidget {
  const ReliabilityScoreScreen({Key? key}) : super(key: key);

  @override
  State<ReliabilityScoreScreen> createState() => _ReliabilityScoreScreenState();
}

class _ReliabilityScoreScreenState extends State<ReliabilityScoreScreen> {
  double progress = 0.0;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    final vm = Provider.of<CheckUserViewModel>(context, listen: false);
    vm.checkUser().then((_) {
      final reliability = vm.reliability;
      final targetProgress = (reliability / 100).clamp(0.0, 1.0);
      _timer = Timer.periodic(const Duration(milliseconds: 50), (t) {
        setState(() {
          if (progress < targetProgress) {
            progress += 0.02;
            if (progress >= targetProgress) {
              progress = targetProgress;
              t.cancel();
            }
          } else {
            t.cancel();
          }
        });
      });
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        automaticallyImplyLeading: false,
        centerTitle: true,
        title: Text(
          'Reliability Score',
          style: TextStyle(
            color: const Color(0xff070707),
            fontWeight: FontWeight.w600,
            fontSize: 18.sp,
          ),
        ),
      ),
      body: Consumer<CheckUserViewModel>(
        builder: (context, vm, _) {
          final reliability = vm.reliability;
          final avatarUrl = vm.avatarUrl;
          final targetProgress = (reliability / 100).clamp(0.0, 1.0);
          final isComplete = reliability == 100 && progress >= 1.0;

          return Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 14.h),
                ScoreCard(score: reliability.toDouble()),
                SizedBox(height: 40.h),
                Center(
                  child: Text(
                    "Top Lemur Badge",
                    style: TextStyle(
                      color: const Color(0xff070707),
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                SizedBox(height: 24.h),
                Center(
                  child: isComplete
                      ? Stack(
                    alignment: Alignment.center,
                    children: [
                      avatarUrl != null
                          ? CircleAvatar(
                        radius: 50.w,
                        backgroundImage: NetworkImage('${ApiEndpoints.baseUrl}/uploads/images/${avatarUrl}'),
                      )
                          : Image.asset(
                        "assets/images/user_2.png",
                        width: 100.w,
                        height: 100.w,
                        fit: BoxFit.contain,
                      ),
                      Positioned(
                        bottom: 0,
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 15.w,
                            vertical: 4.h,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xffF3F7EE),
                            borderRadius: BorderRadius.circular(50.r),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Image.asset(
                                "assets/icons/cap.png",
                                width: 16.w,
                                height: 16.w,
                                color: const Color(0xffFAC84A),
                              ),
                              SizedBox(width: 4.w),
                              Text(
                                "Top Lemur",
                                style: TextStyle(
                                  color: const Color(0xff299C46),
                                  fontSize: 12.sp,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  )
                      : Stack(
                    alignment: Alignment.center,
                    children: [
                      SizedBox(
                        width: 100.w,
                        height: 100.w,
                        child: CircularProgressIndicator(
                          value: progress,
                          backgroundColor: Colors.grey.shade200,
                          color: const Color(0xff299C46),
                          strokeWidth: 8.w,
                          strokeCap: StrokeCap.round,
                        ),
                      ),
                      Container(
                        height: 60.w,
                        width: 60.w,
                        decoration: BoxDecoration(
                          color: const Color(0xffF3F7EE),
                          shape: BoxShape.circle,
                        ),
                        child: Center(
                          child: Image.asset(
                            "assets/icons/clock.png",
                            width: 28.w,
                            height: 28.w,
                            color: const Color(0xff299C46),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 24.h),
                ProgressCard(reliability: reliability),
              ],
            ),
          );
        },
      ),
    );
  }
}
