import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lawn_lemur/homeowner/presentation/view/widgets/custom_app_bar.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import '../../../../../cors/theme/app_colors.dart';
import '../../../viewmodels/job_status/job_status_viewmodel.dart';

class JobStatusScreen extends StatelessWidget {
  const JobStatusScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: "Job Status", showBackButton: false),
      backgroundColor: AppColors.background,
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Consumer<JobStatusViewModel>(
          builder: (context, viewModel, child) {
            return ListView.builder(
              itemCount: viewModel.services.length + 1,
              itemBuilder: (context, index) {
                if (index == viewModel.services.length) {
                  return viewModel.isLoading
                      ? Center(
                    child: LoadingAnimationWidget.staggeredDotsWave(
                      color: AppColors.buttonColor,
                      size: 40.w,
                    ),
                  )
                      : SizedBox();
                } else {
                  final service = viewModel.services[index];
                  return JobCard(
                    jobId: service.sId ?? 'N/A',
                    location: service.address ?? 'Unknown',
                    date: _formatDate(service.date ?? 'Unknown'),
                    time: '2:00 PM',
                    price: '\$${service.price ?? 0}',
                    isJobAvailable: service.active ?? true,
                    isToggling: viewModel.isToggling(service.sId ?? ''),
                    onToggle: (value) async {
                      await context.read<JobStatusViewModel>().toggleJobStatus(service.sId!, value);
                    },
                  );
                }
              },
              controller: viewModel.scrollController,
            );
          },
        ),
      ),
    );
  }

  String _formatDate(String dateString) {
    try {
      DateTime dateTime = DateTime.parse(dateString);
      return DateFormat('dd/MM/yyyy').format(dateTime);
    } catch (e) {
      return dateString;
    }
  }
}

class JobCard extends StatelessWidget {
  final String jobId;
  final String location;
  final String date;
  final String time;
  final String price;
  final bool isJobAvailable;
  final bool isToggling;
  final Function(bool) onToggle;

  const JobCard({
    Key? key,
    required this.jobId,
    required this.location,
    required this.date,
    required this.time,
    required this.price,
    required this.isJobAvailable,
    required this.isToggling,
    required this.onToggle,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 10.h),
      padding: EdgeInsets.all(15.w),
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(
          color: AppColors.borderGray,
          width: 1.0,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.grey.withOpacity(0.2),
            spreadRadius: 2,
            blurRadius: 5,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Image.asset("assets/icons/location.png", height: 20.h, width: 20.w),
              SizedBox(width: 5.w),
              Text(
                location,
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w500,
                  color: AppColors.textPrimary,
                ),
              ),
              Spacer(),
              Text(
                price,
                style: TextStyle(
                  fontSize: 24.sp,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
              ),
            ],
          ),
          SizedBox(height: 5.h),
          Row(
            children: [
              Image.asset("assets/icons/calender.png", height: 20.h, width: 20.w),
              SizedBox(width: 5.w),
              Text(
                date,
                style: TextStyle(
                  fontSize: 14.sp,
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
          SizedBox(height: 8),
          Divider(
            color: AppColors.borderGray,
            thickness: 1.h,
          ),
          Row(
            children: [
              Text(
                isJobAvailable ? 'Job available' : 'Job unavailable',
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w500,
                  color: AppColors.textPrimary,
                ),
              ),
              Spacer(),
              SizedBox(
                width: 51.w, // Standard width of CupertinoSwitch
                height: 31.h, // Standard height of CupertinoSwitch
                child: isToggling
                    ? Center(
                  child: LoadingAnimationWidget.staggeredDotsWave(
                    color: AppColors.buttonColor,
                    size: 24.w,
                  ),
                )
                    : CupertinoSwitch(
                  value: isJobAvailable,
                  onChanged: onToggle,
                  activeTrackColor: AppColors.buttonColor,
                  inactiveTrackColor: AppColors.borderGray,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}