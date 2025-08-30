import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../cors/theme/app_colors.dart';
import '../../../../lemur/presentation/view/activity/widgets/activity_card.dart';
import '../../../../lemur/presentation/viewmodels/activity/activity_viewmodel.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar:AppBar(
        backgroundColor: AppColors.white,
        elevation: 0,
        centerTitle: true,
       title: Text("Notification",style: TextStyle(color: Color(0xff070707),fontSize: 18.sp,fontWeight: FontWeight.w600),)
      ),
      body: Consumer<ActivityViewmodel>(
        builder: (context, viewModel, _) {
          if (viewModel.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (viewModel.isError) {
            return Center(
              child: Text(
                'Error: ${viewModel.errorMessage}',
                style: TextStyle(fontSize: 14.sp, color: AppColors.textSecondary),
              ),
            );
          }

          final activities = viewModel.activityData?.activities ?? [];

          return ListView.builder(
            padding: EdgeInsets.symmetric(vertical: 16.h),
            itemCount: activities.length,
            itemBuilder: (context, index) {
              return ActivityCard(activity: activities[index]);
            },
          );
        },
      ),
    );
  }
}
