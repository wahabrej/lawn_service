import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import '../../../../../cors/theme/app_colors.dart';
import '../../../viewmodels/my_job/confirm_schedule_job/confirm_schedule_jobs_provider.dart';
import '../widgets/completed_job_card_lemur.dart';

class CompletedJobs extends StatelessWidget {
  const CompletedJobs({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ConfirmScheduleJobsProvider>(
      context,
      listen: false,
    );

    return FutureBuilder(
      future: provider.fetchConfirmedAppointments("completed"),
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
          return Center(child: Text('server error'));
        }

        final appointments = provider.confirmedAppointments;

        return ListView(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
          children: [
            Text(
              "Jobs In Completed",
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.w600,
                color: Colors.black,
              ),
            ),
            SizedBox(height: 12.h),
            if (appointments.isEmpty)
              const Padding(
                padding: EdgeInsets.only(top: 24),
                child: Center(child: Text("No jobs found.")),
              ),
            ...appointments.map(
              (job) => Padding(
                padding: EdgeInsets.only(bottom: 12.h),
                child: CompletedJobCardLemur(
                  avatarUrl:
                      job.serviceId?.lawncoverphoto ??
                      "https://i.pravatar.cc/150?u=${job.sId ?? ''}",
                  serviceId: job.serviceId?.sId ?? "N/A",
                  location: job.serviceId?.address ?? "N/A",
                  appointmentId: job.sId ?? "Unknown",
                  jobId: job.sId ?? "Unknown",
                  date: job.appointmentDate ?? "N/A",
                  price: job.price ?? 0,
                  status: job.status ?? "N/A",

                  onCancel: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("Job cancelled"),
                        backgroundColor: Colors.redAccent,
                      ),
                    );
                  },
                  onViewDetails: () {
                    Navigator.pushNamed(context, '/jobs-details-lemur');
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
