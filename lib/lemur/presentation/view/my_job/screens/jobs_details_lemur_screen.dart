import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lawn_lemur/lemur/presentation/viewmodels/my_job/lemur_single_job_detail_screen_provider.dart';
import 'package:provider/provider.dart';
import '../../../../../cors/constants/api_endpoints.dart';
import '../../../../../cors/routes/route_names.dart';
import '../../../../../cors/theme/app_colors.dart';
import '../../../../../homeowner/data/model/job_status/job_status_response.dart';
import '../../../../../homeowner/presentation/view/home/job_profile_detail/widget/about_lemur.dart';
import '../../../../../homeowner/presentation/view/home/job_profile_detail/widget/review_widget.dart';
import '../../../../../homeowner/presentation/view/widgets/primary_button.dart';
import '../../../viewmodels/my_job/confirm_schedule_job/confirm_schedule_jobs_provider.dart';

class JobsDetailsLemurScreen extends StatefulWidget {
  const JobsDetailsLemurScreen({super.key});

  @override
  State<JobsDetailsLemurScreen> createState() => _JobsDetailsLemurScreenState();
}

class _JobsDetailsLemurScreenState extends State<JobsDetailsLemurScreen> {
  String? _serviceId;
  String? _appointmentId;

  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      final Map<String, dynamic>? args =
          ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
      if (args != null) {
        _serviceId = args['serviceId'] as String?;
        _appointmentId = args['appointmentId'] as String?;
      }

      debugPrint("The detail screen service ID is $_serviceId");
      debugPrint("Appointment id for detail screen $_appointmentId");

      if (_serviceId != null) {
        Provider.of<LemurSingleJobDetailScreenProvider>(
          context,
          listen: false,
        ).singleJobDetail(_serviceId);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<LemurSingleJobDetailScreenProvider>(context);
    final confirmScheduleJobsProvider =
        Provider.of<ConfirmScheduleJobsProvider>(context);
    final appointment = confirmScheduleJobsProvider.singleAppointment?.data;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        title: Text(
          "Job Details",
          style: TextStyle(
            color: const Color(0xff070707),
            fontWeight: FontWeight.w600,
            fontSize: 18.sp,
          ),
        ),
        centerTitle: true,
      ),
      body:
          provider.isLoading
              ? const Center(child: CircularProgressIndicator())
              : provider.errorMessage != null
              ? Center(child: Text(provider.errorMessage!))
              : provider.service?.service == null
              ? const Center(child: Text("No service details found"))
              : SingleChildScrollView(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (provider.service!.service!.lawncoverphoto != null)
                        Container(
                          height: 206.h,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12.r),
                            image: DecorationImage(
                              image:
                                  provider.service!.service!.lawncoverphoto !=
                                          null
                                      ? NetworkImage(
                                        "${ApiEndpoints.baseUrl}/uploads/images/${provider.service!.service!.lawncoverphoto}",
                                      )
                                      : const AssetImage(
                                            'assets/images/field_1.png',
                                          )
                                          as ImageProvider,
                              fit: BoxFit.cover,
                            ),
                          ),
                        )
                      else
                        Image.network(
                          'https://via.placeholder.com/150',
                          height: 150,
                          width: 150,
                          fit: BoxFit.cover,
                        ),
                      SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Id: ${provider.service!.service!.sId ?? 'N/A'}",
                            style: TextStyle(
                              fontSize: 13.sp,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            "\$${provider.service!.service!.price ?? 'N/A'}",
                            style: TextStyle(
                              fontSize: 18.sp,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      Text(provider.service!.service!.date ?? ''),
                      SizedBox(height: 20),

                      Text(
                        provider.service!.service!.description ??
                            'No description available',
                      ),

                      SizedBox(height: 12.h),
                      PrimaryButton(
                        text: "I am On the way",
                        backgroundColor: AppColors.buttonColor,
                        onPressed: () {
                          if (_appointmentId != null) {
                            debugPrint(
                              "Appointment Id: $_appointmentId | Worker Id: $_appointmentId",
                            );

                            confirmScheduleJobsProvider.updateAppointmentStage(
                              _appointmentId!,
                              'on-the-way',
                            );

                            Navigator.pushNamed(
                              context,
                              RouteNames.showLocation,
                              arguments: {
                                'serviceId': _serviceId,
                                'appointmentId':
                                    _appointmentId, // This is the key part!
                              },
                            );
                          } else {
                            debugPrint(
                              "Error: Appointment or Worker ID is null",
                            );
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text(
                                  'Appointment or Worker ID is missing.',
                                ),
                                backgroundColor: Colors.red,
                              ),
                            );
                          }
                        },
                      ),

                      SizedBox(height: 28.h),
                      const AboutLemur(),
                      SizedBox(height: 12.h),
                      const Divider(),
                      const ReviewWidget(),
                    ],
                  ),
                ),
              ),
    );
  }

  String _formatDate(String? date) {
    if (date == null) return 'No date';
    try {
      final dateTime = DateTime.parse(date);
      return '${dateTime.day}/${dateTime.month}/${dateTime.year}';
    } catch (_) {
      return 'Invalid date';
    }
  }

  String _formatTime(String? date) {
    if (date == null) return 'No time';
    try {
      final dateTime = DateTime.parse(date);
      final hour = dateTime.hour % 12 == 0 ? 12 : dateTime.hour % 12;
      return '$hour:${dateTime.minute.toString().padLeft(2, '0')} ${dateTime.hour >= 12 ? 'PM' : 'AM'}';
    } catch (_) {
      return 'Invalid time';
    }
  }
}
