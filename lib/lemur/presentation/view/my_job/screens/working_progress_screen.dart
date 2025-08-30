import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'package:lawn_lemur/cors/routes/route_names.dart';
import 'package:lawn_lemur/homeowner/presentation/view/profile/edit_profile/widgets/photo_upload_widget.dart';
import 'package:lawn_lemur/homeowner/presentation/view/widgets/primary_button.dart';
import 'package:provider/provider.dart';
import '../../../viewmodels/my_job/confirm_schedule_job/confirm_schedule_jobs_provider.dart';

class WorkingProgressScreen extends StatefulWidget {
  const WorkingProgressScreen({super.key});

  @override
  _WorkingProgressScreenState createState() => _WorkingProgressScreenState();
}

class _WorkingProgressScreenState extends State<WorkingProgressScreen> {
  File? _selectedImage;
  String? _serviceId;
  String? _appointmentId;

  Future<void> _pickImage() async {
    final ImagePicker picker = ImagePicker();
    final XFile? imageFile = await picker.pickImage(source: ImageSource.gallery);

    if (imageFile != null) {
      setState(() {
        _selectedImage = File(imageFile.path);
      });
    }
  }

  @override
  initState() {
    super.initState();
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
  Widget build(BuildContext context) {
    final confirmScheduleJobsProvider = Provider.of<ConfirmScheduleJobsProvider>(context);
    final appointment = confirmScheduleJobsProvider.singleAppointment?.data;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.transparent,
        automaticallyImplyLeading: false,
        title: Text(
          'Job In Progress',
          style: TextStyle(
            fontSize: 18.sp,
            fontWeight: FontWeight.w600,
            color: const Color(0xff070707),
          ),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: 40.h),
            Text(
              "You've started this job. Finish the task and\ntake an after photo once complete.",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.w400,
                color: const Color(0xff4A4C56),
              ),
            ),
            SizedBox(height: 24.h),
            PhotoUploadWidget(
              imageFile: _selectedImage,
              onTap: _pickImage,
            ),
            SizedBox(height: 87.h),
            Text(
              "Don’t forget to upload an “After” photo\nwhen done.",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.w400,
                color: const Color(0xff777980),
              ),
            ),
            const Spacer(),
            PrimaryButton(
              text: "Job Complete",
              onPressed: () {
                if (_appointmentId != null) {
                  debugPrint("I have arrived. Appointment Id: $_appointmentId");
                  confirmScheduleJobsProvider.updateAppointmentStage(
                    _appointmentId!,
                    'job-completed',
                    _selectedImage,
                  );
                  confirmScheduleJobsProvider.setAfterPhoto(_selectedImage!);


                  Navigator.pushNamed(
                    context,
                    RouteNames.lemur_seeLemurWorkScreen,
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

            SizedBox(height: 40.h),
          ],
        ),
      ),
    );
  }
}