import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../cors/theme/app_colors.dart';
import '../tabs/cancelled_jobs.dart';
import '../tabs/completed_jobs.dart';
import '../tabs/pending_jobs.dart';
import '../tabs/progress_jobs.dart';

class MyJobsScreen extends StatelessWidget {
  const MyJobsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        backgroundColor: AppColors.background,
        appBar: AppBar(
          backgroundColor: AppColors.white,
          centerTitle: true,
          automaticallyImplyLeading: false,
          elevation: 0,
          title: Text(
            'My Jobs',
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
            ),
          ),
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(48.0),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 8.h),
              child: TabBar(
                automaticIndicatorColorAdjustment: true,
                labelColor: AppColors.textPrimary,
                tabAlignment: TabAlignment.center,
                unselectedLabelColor: AppColors.textSecondary,
                labelStyle: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w500,
                ),
                unselectedLabelStyle: TextStyle(fontSize: 14.sp),
                indicatorColor: AppColors.buttonColor,
                indicatorWeight: 2,
                indicatorSize: TabBarIndicatorSize.tab,
                isScrollable: true,
                tabs: const [
                  Tab(text: "Pending"),
                  Tab(text: "Progress"),
                  Tab(text: "Completed"),
                  Tab(text: "Cancelled"),
                ],
              ),
            ),
          ),
        ),
        body: const TabBarView(
          children: [
            PendingJobs(),
            ProgressJobs(),
            CompletedJobs(),
            CancelledJobs(),
          ],
        ),
      ),
    );
  }
}
