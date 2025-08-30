import 'package:flutter/material.dart';
import '../../../../../cors/routes/route_names.dart';
import '../../widgets/primary_button.dart';
import '../widgets/lawn_photo_uploader.dart';
import '../widgets/profile_setup_progress.dart';

class AddLawnPhotoScreen extends StatelessWidget {
  const AddLawnPhotoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            SizedBox(height: 24),
            ProfileSetupProgress(
              progress: 0.7,
              onSkip: () {
                Navigator.pushNamed(context, RouteNames.lemur_addCardScreen)  ;

              },
              onBack: () {
                Navigator.pop(context);
              },
              isOnBack: true,
            ),
            SizedBox(height: 24),
            LawnPhotoUploader(
              imagePath: null,
              onUploadTap: () {
                // open file picker or camera
              },
            ),
            SizedBox(height: 24),
            Spacer(),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: PrimaryButton(text: "Continue", onPressed: () {
                // Handle continue action
                Navigator.pushNamed(context, RouteNames.lemur_addCardScreen); // Replace with actual route
              }),
            ),
            SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
