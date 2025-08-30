import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../cors/routes/route_names.dart';
import '../widgets/profile_action_buttons.dart';
import '../widgets/profile_photo_uploader.dart';
import '../widgets/profile_setup_progress.dart';

class ProfileSetup extends StatelessWidget {
  const ProfileSetup({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(height: 24.h),
            ProfileSetupProgress(
              progress: 0.25,
              onSkip: () {
                Navigator.pushNamed(
                  context,
                  RouteNames.addBioScreen ,
                );
              },
              onBack: () {
                Navigator.pop(context);
              },
              //isOnBack: true,
            ),
            SizedBox(height: 24.h),
            ProfilePhotoUploader(),
            Spacer(),
            ProfileActionButtons(
              onReupload: () {
                // Handle re-upload
              },
              onSubmit: () {
                Navigator.pushNamed(context, RouteNames.addBioScreen);
                // Handle submit
              },
            ),
            SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}
