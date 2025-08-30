import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import '../../../../../cors/theme/app_colors.dart';
import '../../../viewmodels/my_job/confirm_schedule_job/confirm_schedule_jobs_provider.dart';
import '../widgets/in_progress_job_card.dart';

class ScheduleJob extends StatelessWidget {
  const ScheduleJob({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ConfirmScheduleJobsProvider>(
      context,
      listen: false,
    );

    return FutureBuilder(
      future: provider.fetchConfirmedAppointments("confirmed"),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting ||
            provider.isLoading) {
          return Center(
            child: LoadingAnimationWidget.staggeredDotsWave(
              color: AppColors.buttonColor, // Match theme
              size: 40.w,
            ),
          );
        }

        if (provider.error != null) {
          return Center(child: Text('Server error: ${provider.error}'));
        }

        if (provider.confirmedAppointments.isEmpty) {
          return const Center(child: Text('No jobs found.'));
        }

        final appointments = provider.confirmedAppointments;

        return ListView(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
          children: [
            Text(
              "Jobs In Progress",
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.w600,
                color: Colors.black,
              ),
            ),
            SizedBox(height: 12.h),
            ...appointments.map(
                  (job) => Padding(
                padding: EdgeInsets.only(bottom: 12.h),
                child: ScheduleJobCard(
                  avatarUrl: job.serviceId?.lawncoverphoto ?? "https://i.pravatar.cc/150?u=${job.sId ?? ''}",
                  serviceId: job.serviceId?.sId ?? "N/A",
                  appointmentId: job.sId ?? "N/A",
                  userID: job.userId ?? "Unknown",
                  workerId: job.workerId ?? "Unknown",
                  price: job.price ?? 0,
                  date: job.appointmentDate ?? "N/A",
                  address: job.serviceId?.address ?? "N/A",
                  onCancel: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("Job cancelled"),
                        backgroundColor: Colors.redAccent,
                      ),
                    );
                  },
                  onViewDetails: () {
                    Navigator.pushNamed(
                      context,
                      '/jobs-details-lemur',
                      arguments: {
                        'serviceId': job.serviceId?.sId,
                        'appointmentId': job.sId,
                      },
                    );
                  },
                ),
              ),
            ),
            SizedBox(height: 20.h),
          ],
        );
      },
    );
  }
}