import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lawn_lemur/cors/routes/app_routes.dart';
import 'package:lawn_lemur/cors/routes/route_names.dart';
import 'package:provider/provider.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../../viewmodels/profile_setup/multi_step_provider.dart';
import '../widget/add_address_step.dart';
import '../widget/add_card_details_step.dart';
import '../widget/upload_profile_photo_step.dart';

class MultiStepScreenLemur extends StatefulWidget {
  const MultiStepScreenLemur({super.key});

  @override
  State<MultiStepScreenLemur> createState() => _MultiStepScreenState();
}

class _MultiStepScreenState extends State<MultiStepScreenLemur> {
  final PageController _controller = PageController();

  @override
  void initState() {
    super.initState();
    _requestPermissions();
  }

  Future<void> _requestPermissions() async {
    var status = await Permission.photos.status;
    if (!status.isGranted) {
      await Permission.photos.request();
    }
  }

  void nextStep() async {
    final provider = Provider.of<MultiStepProvider>(context, listen: false);
    if (provider.validateStep(provider.currentStep)) {
      if (provider.currentStep < 2) {
        _controller.nextPage(duration: const Duration(milliseconds: 300), curve: Curves.easeIn);
        provider.setCurrentStep(provider.currentStep + 1);
      } else {
        Navigator.pushNamed(context, RouteNames.lemur_parentScreens);
        // Trigger API call on final step
        await provider.lemurProfileSetup();
        // if (provider.errorMessage == null) {
        //   ScaffoldMessenger.of(context).showSnackBar(
        //     const SnackBar(content: Text('Profile setup complete!')),
        //   );
        //   Navigator.pop(context);
        // } else {
        //   ScaffoldMessenger.of(context).showSnackBar(
        //     SnackBar(content: Text(provider.errorMessage!)),
        //   );
        // }
      }
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill all required fields.')),
      );
    }
  }

  void skipStep() {
    final provider = Provider.of<MultiStepProvider>(context, listen: false);
    if (provider.currentStep < 2) {
      _controller.nextPage(duration: const Duration(milliseconds: 300), curve: Curves.easeIn);
      provider.setCurrentStep(provider.currentStep + 1);
    }
  }

  void previousStep() {
    final provider = Provider.of<MultiStepProvider>(context, listen: false);
    if (provider.currentStep > 0) {
      _controller.previousPage(duration: const Duration(milliseconds: 300), curve: Curves.easeIn);
      provider.setCurrentStep(provider.currentStep - 1);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(
      //   title: const Text(''),
      //   backgroundColor: Colors.transparent,
      //   elevation: 0,
      //   leading:
      //       : null,
      // ),
      body: SafeArea(
        child: Column(
          children: [

            Padding(
              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      SizedBox(width: 8.w),
                      Container(
                        width: MediaQuery.of(context).size.width * 0.86,
                        height: 10.h,
                        decoration: BoxDecoration(
                          color: Colors.grey[300],
                          borderRadius: BorderRadius.circular(12), // Outer bar radius
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(12), // Same radius for inner bar clipping
                          child: FractionallySizedBox(
                            alignment: Alignment.centerLeft,
                            widthFactor: (Provider.of<MultiStepProvider>(context).currentStep + 1) / 3,
                            child: Container(
                              height: 6.h, // Should match parent height
                              color: const Color(0xff1877F2),
                            ),
                          ),
                        ),
                      ),

                    ],
                  ),

                ],
              ),
            ),

            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Provider.of<MultiStepProvider>(context).currentStep > 0
                      ? IconButton(
                    icon: const Icon(
                      Icons.arrow_back_ios,
                      color: Colors.black,
                      semanticLabel: 'Go to previous step',
                    ),
                    onPressed: previousStep,
                  )
                      : const SizedBox(width: 48), // Placeholder to maintain spacing
                  TextButton(
                    onPressed: skipStep,
                    child: Text(
                      'Skip',
                      style: TextStyle(fontSize: 14.sp, color: Colors.grey),
                      semanticsLabel: 'Skip this step',
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: PageView(
                controller: _controller,
                physics: const NeverScrollableScrollPhysics(),
                children: [
                  UploadProfilePhotoStep(),
                  AddAddressStep(),
                  AddCardDetailsStep(),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.all(16.w),
              child: SizedBox(
                width: double.infinity,
                height: 50.h,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xff2A9C46),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                  ),
                  onPressed: nextStep,
                  child: Text(
                    Provider.of<MultiStepProvider>(context).currentStep == 0
                        ? 'Submit'
                        : Provider.of<MultiStepProvider>(context).currentStep == 2
                        ? 'Add Card'
                        : 'Continue',
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w500,
                      color: Colors.white,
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
}