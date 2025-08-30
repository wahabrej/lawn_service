import 'package:flutter/material.dart';
import 'package:lawn_lemur/cors/routes/route_names.dart';

import '../../widgets/primary_button.dart';
import '../widgets/add_card_details_widget.dart';
import '../widgets/profile_setup_progress.dart';

class AddCardScreen extends StatelessWidget {
  const AddCardScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            SizedBox(height: 24),
            ProfileSetupProgress(
              progress: 0.9,
              onSkip: () {
                Navigator.pushNamed(context, RouteNames.parentScreens)  ;

              },
              onBack: () {
                Navigator.pop(context);
              },
              isOnBack: true,
            ),
            AddCardDetailsWidget(),
            Spacer(),
            Padding(
              padding: const EdgeInsets.all(20),
              child: PrimaryButton(
                text: "Add Card",
                onPressed: () {
                  Navigator.pushNamed(context, RouteNames.parentScreens);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
