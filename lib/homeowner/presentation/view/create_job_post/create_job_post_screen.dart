import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'package:lawn_lemur/cors/routes/route_names.dart';
import 'package:lawn_lemur/homeowner/presentation/view/create_job_post/widget/job_details_step.dart';
import 'package:lawn_lemur/homeowner/presentation/view/create_job_post/widget/review_step.dart';
import 'dart:io';
import 'package:lawn_lemur/homeowner/presentation/view/create_job_post/widget/upload_photo_step.dart';
import 'package:provider/provider.dart';
import 'package:lawn_lemur/homeowner/presentation/viewmodels/post_job/post_job_provider.dart';
import 'package:lawn_lemur/cors/services/user_id_storage.dart';
import 'package:lawn_lemur/homeowner/domain/entities/post_job/post_job_request.dart';

class CreatePostScreen extends StatefulWidget {
  final String? fromScreen;

  const CreatePostScreen({super.key, this.fromScreen});

  @override
  State<CreatePostScreen> createState() => _CreatePostScreenState();
}

class _CreatePostScreenState extends State<CreatePostScreen> {
  final PageController _controller = PageController();
  int _currentStep = 0;

  final addressController = TextEditingController();
  final jobDescController = TextEditingController();
  final priceController = TextEditingController();
  final dateController = TextEditingController();
  String lawnSize =
      "Tiny - Just a small patch (e.g. front yard only, takes ~10–15 min)";
  DateTime? selectedDate;
  TimeOfDay? selectedTime;

  void pickImage(File? image) {
    setState(() {
      Provider.of<PostJobProvider>(
        context,
        listen: false,
      ).setSelectedImage(image);
    });

    if (image != null) {
      print("Selected image path: ${image.path}");
    } else {
      print("No image selected.");
    }
  }

  void nextPage() async {
    if (_currentStep < 2) {
      debugPrint("Navigating to next step...");
      _controller.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeIn,
      );
      setState(() => _currentStep++);
    } else {
      debugPrint("Submitting...");
      final userIdStorage = UserIdStorage();
      final userId = await userIdStorage.getUserId();

      if (userId == null) {
        showDialog(
          context: context,
          builder: (BuildContext context) {
            return AlertDialog(
              title: const Text('Error'),
              content: const Text("User ID is missing. Please log in again."),
              actions: [
                TextButton(
                  onPressed:
                      () =>
                          Navigator.pushNamed(context, RouteNames.loginScreen),
                  child: const Text('Log In'),
                ),
              ],
            );
          },
        );
        return;
      }

      final provider = Provider.of<PostJobProvider>(context, listen: false);
      DateTime submissionDate = selectedDate ?? DateTime.now();
      if (selectedTime != null) {
        submissionDate = DateTime(
          submissionDate.year,
          submissionDate.month,
          submissionDate.day,
          selectedTime!.hour,
          selectedTime!.minute,
        );
      }

      final request = PostJobRequest(
        address: addressController.text,
        description: jobDescController.text,
        size: lawnSize,
        price: int.tryParse(priceController.text) ?? 0,
        date: submissionDate,
        lawncoverphoto: provider.selectedImage?.path ?? '',
        userId: userId,
      );

      await provider.createPostJob(request);

      if (provider.errorMessage.isEmpty) {
        showDialog(
          context: context,
          barrierDismissible: false,
          builder: (BuildContext context) {
            return AlertDialog(
              content: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(height: 32.h),
                  Image.asset(
                    'assets/images/success.png',
                    height: 109.h,
                    width: 109.w,
                  ),
                  SizedBox(height: 20.h),
                  Text(
                    "Job Post Created Successfully!",
                    style: TextStyle(
                      color: const Color(0xff070707),
                      fontSize: 24.sp,
                      fontWeight: FontWeight.w600,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 12.h),
                  Text(
                    "Great job! We’ve shared your request with available Lemurs.",
                    style: TextStyle(
                      color: const Color(0xff777980),
                      fontWeight: FontWeight.w400,
                      fontSize: 14.sp,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 20.h),
                  SizedBox(
                    width: MediaQuery.of(context).size.width * 0.8,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xff1877F2),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(6.r),
                        ),
                      ),
                      onPressed: () {
                        Navigator.pushNamedAndRemoveUntil(
                          context,
                          RouteNames.parentScreens,
                          (route) => false,
                        );
                      },
                      child: Text(
                        "Done",
                        style: TextStyle(
                          color: const Color(0xffFFFFFF),
                          fontWeight: FontWeight.w400,
                          fontSize: 16.sp,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      } else {
        showDialog(
          context: context,
          builder: (BuildContext context) {
            return AlertDialog(
              title: const Text('Error'),
              content: Text(provider.errorMessage),
              actions: [
                TextButton(
                  onPressed: () {
                    // provider.clearError();
                    Navigator.pop(context);
                  },
                  child: const Text('Try Again'),
                ),
              ],
            );
          },
        );
      }
    }
  }

  Widget buildProgress() {
    List<String> steps = ["Upload Photo", "Job Details", "Submit"];
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(steps.length, (index) {
              return Text(
                steps[index],
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w500,
                  color: index <= _currentStep ? Colors.green : Colors.black,
                ),
              );
            }),
          ),
          SizedBox(height: 8.h),
          Stack(
            alignment: Alignment.centerLeft,
            children: [
              Container(height: 2, color: Colors.grey[300]),
              Container(
                height: 2,
                width:
                    (_currentStep + 1) *
                    (MediaQuery.of(context).size.width - 48) /
                    steps.length,
                color: Colors.green,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: List.generate(steps.length, (index) {
                  bool isActive = index <= _currentStep;
                  return Container(
                    height: 20,
                    width: 20,
                    decoration: BoxDecoration(
                      color: isActive ? Colors.green : Colors.white,
                      border: Border.all(
                        color: isActive ? Colors.green : Colors.grey,
                        width: 1,
                      ),
                      shape: BoxShape.circle,
                    ),
                  );
                }),
              ),
            ],
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:
          widget.fromScreen != 'parentScreen'
              ? AppBar(
                centerTitle: true,
                title: const Text("Create Post"),
                backgroundColor: Colors.transparent,
              )
              : null,
      body: SafeArea(
        child: Column(
          children: [
            buildProgress(),
            Expanded(
              child: PageView(
                controller: _controller,
                physics: const NeverScrollableScrollPhysics(),
                children: [
                  UploadPhotoStep(onPickImage: pickImage),
                  JobDetailsStep(
                    addressController: addressController,
                    jobDescController: jobDescController,
                    priceController: priceController,
                    dateController: dateController,
                    lawnSize: lawnSize,
                    onLawnSizeChanged: (val) => setState(() => lawnSize = val),
                    selectedDate: selectedDate,
                    onDateSelected:
                        (date) => setState(() => selectedDate = date),
                    selectedTime: selectedTime,
                    onTimeSelected:
                        (time) => setState(() => selectedTime = time),
                  ),
                  Consumer<PostJobProvider>(
                    builder:
                        (context, provider, child) => ReviewStep(
                          selectedImage: provider.selectedImage,
                          address: addressController.text,
                          description: jobDescController.text,
                          lawnSize: lawnSize,
                          price: priceController.text,
                          selectedDate: selectedDate,
                          selectedTime: selectedTime,
                        ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: SizedBox(
                width: double.infinity,
                height: 50,
                child: OutlinedButton(
                  onPressed: nextPage,
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(
                      color:
                          _currentStep == 2
                              ? Colors.green
                              : const Color(0xff1877F2),
                      width: 1.5,
                    ),
                    backgroundColor:
                        _currentStep == 2
                            ? const Color(0xff2A9C46)
                            : Colors.white,
                    foregroundColor:
                        _currentStep == 2
                            ? Colors.white
                            : const Color(0xff1877F2),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: Text(
                    _currentStep == 2 ? "Submit" : "Next",
                    style: TextStyle(
                      fontWeight: FontWeight.w400,
                      fontSize: 16.sp,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    addressController.dispose();
    jobDescController.dispose();
    priceController.dispose();
    dateController.dispose();
    _controller.dispose();
    super.dispose();
  }
}
