import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lawn_lemur/cors/routes/route_names.dart';
import 'package:lawn_lemur/homeowner/presentation/view/widgets/custom_app_bar.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:lawn_lemur/homeowner/presentation/view/widgets/primary_button.dart';
import 'package:provider/provider.dart';
import '../../../../../cors/services/location_service.dart';
import '../../../../../cors/theme/app_colors.dart';
import '../../../viewmodels/my_job/confirm_schedule_job/confirm_schedule_jobs_provider.dart';

class ShowLocation extends StatefulWidget {
  const ShowLocation({super.key});

  @override
  State<ShowLocation> createState() => _ShowLocationState();
}

class _ShowLocationState extends State<ShowLocation> {
  String? _serviceId;
  String? _appointmentId;
  late final LocationService _locationService;
  String currentLocation = "Fetching location...";

  @override
  void initState() {
    super.initState();
    _locationService = LocationService();
    _locationService.locationStream.listen((newLocation) {
      setState(() {
        currentLocation = newLocation;
      });
    });

    // Correctly retrieve the arguments from the route
    // Using a Future.microtask ensures the context is available
    Future.microtask(() {
      final Map<String, dynamic>? args =
          ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
      if (args != null) {
        _serviceId = args['serviceId'] as String?;
        _appointmentId = args['appointmentId'] as String?;
      }
      debugPrint("ShowLocation screen - serviceId: $_serviceId");
      debugPrint("ShowLocation screen - appointmentId: $_appointmentId");
    });
  }

  @override
  void dispose() {
    _locationService.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final confirmScheduleJobsProvider =
        Provider.of<ConfirmScheduleJobsProvider>(context, listen: false);

    final steps = [
      const ProgressStep(
        time: '2:00 PM',
        title: 'Journey Started',
        status: StepStatus.completed,
      ),
      ProgressStep(
        time: '2:15 PM',
        title: currentLocation,
        status: StepStatus.inProgress,
      ),
      const ProgressStep(
        time: '2:20 PM',
        title: "I've Arrived",
        status: StepStatus.pending,
      ),
    ];

    final bool canSeeWork = steps.last.status == StepStatus.completed;

    return Scaffold(
      appBar: const CustomAppBar(title: "En Route", showBackButton: false),
      backgroundColor: AppColors.primary,
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Column(
          children: [
            SizedBox(height: 20.h),
            Container(
              padding: EdgeInsets.only(bottom: 16.h),
              decoration: BoxDecoration(
                border: Border.all(
                  color: AppColors.textGreenSecondary.withOpacity(0.3),
                ),
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.symmetric(vertical: 12.h),
                    decoration: BoxDecoration(
                      color: AppColors.cardHeader,
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(12.r),
                      ),
                    ),
                    child: Center(
                      child: Text(
                        'Track Progress',
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: 16.w,
                      vertical: 12.h,
                    ),
                    child: Column(
                      children:
                          steps.asMap().entries.map((entry) {
                            final index = entry.key;
                            final step = entry.value;
                            final isLast = index == steps.length - 1;
                            return _StepTile(step: step, isLast: isLast);
                          }).toList(),
                    ),
                  ),
                ],
              ),
            ),
            const Spacer(),
            PrimaryButton(
              text: "I have Arrived",
              backgroundColor: AppColors.buttonColor,
              onPressed: () {
                if (_appointmentId != null) {
                  debugPrint("I have arrived. Appointment Id: $_appointmentId");
                  confirmScheduleJobsProvider.updateAppointmentStage(
                    _appointmentId!,
                    'arrived',
                  );

                  // Navigate to the next screen, passing the IDs again if needed
                  Navigator.pushNamed(
                    context,
                    RouteNames.beforeLoanPhotoScreen,
                    arguments: {
                      'serviceId': _serviceId,
                      'appointmentId': _appointmentId,
                    },
                  );
                } else {
                  debugPrint("Error: Appointment ID is null on arrival.");
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Appointment ID is missing.'),
                      backgroundColor: Colors.red,
                    ),
                  );
                }
              },
            ),
            SizedBox(height: 32.h),
          ],
        ),
      ),
    );
  }
}

enum StepStatus { completed, inProgress, pending }

class ProgressStep {
  final String time;
  final String title;
  final StepStatus status;

  const ProgressStep({
    required this.time,
    required this.title,
    required this.status,
  });
}

class _StepTile extends StatelessWidget {
  final ProgressStep step;
  final bool isLast;

  const _StepTile({required this.step, required this.isLast});

  @override
  Widget build(BuildContext context) {
    Widget icon;
    Color lineColor;

    switch (step.status) {
      case StepStatus.completed:
        icon = Container(
          width: 18.w,
          height: 18.w,
          decoration: BoxDecoration(
            color: AppColors.buttonColor,
            shape: BoxShape.circle,
            border: Border.all(color: AppColors.primary, width: 2.w),
          ),
        );
        lineColor = AppColors.buttonColor;
        break;
      case StepStatus.inProgress:
        icon = LoadingAnimationWidget.hexagonDots(
          color: AppColors.grey,
          size: 18.w,
        );
        lineColor = AppColors.borderGray;
        break;
      case StepStatus.pending:
      default:
        icon = Container(
          width: 18.w,
          height: 18.w,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: AppColors.borderGray, width: 2.w),
          ),
        );
        lineColor = AppColors.borderGray;
        break;
    }

    return Padding(
      padding: EdgeInsets.only(bottom: isLast ? 0 : 12.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 60.w,
            alignment: Alignment.topLeft,
            child: Text(
              step.time,
              style: TextStyle(
                fontSize: 14.sp,
                color:
                    step.status == StepStatus.pending
                        ? AppColors.textGraySecondary.withOpacity(0.5)
                        : AppColors.textGraySecondary,
              ),
            ),
          ),
          Column(
            children: [
              icon,
              if (!isLast)
                Container(width: 2.w, height: 32.h, color: lineColor),
            ],
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(top: 2.h),
              child: Text(
                step.title,
                style: TextStyle(
                  fontSize: 14.sp,
                  color:
                      step.status == StepStatus.pending
                          ? AppColors.textGraySecondary.withOpacity(0.5)
                          : AppColors.textPrimary,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
