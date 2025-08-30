import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';


import '../../../../../cors/theme/app_colors.dart';
import '../../../viewmodels/activity/activity_viewmodel.dart';
import '../../widgets/custom_app_bar.dart';
import '../widgets/activity_card.dart';

class ActivityScreen extends StatelessWidget {
  const ActivityScreen({super.key});


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: CustomAppBar(title: "Activity", showBackButton: false),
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
