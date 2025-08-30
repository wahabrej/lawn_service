import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../../../cors/routes/route_names.dart';
import '../widgets/add_address_form.dart';
import '../widgets/add_bio_input_field.dart';
import '../widgets/profile_setup_progress.dart';

class AddBioScreen extends StatelessWidget {
  const AddBioScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: 24),

              ProfileSetupProgress(
                progress: 0.4,
                onSkip: () {
                  Navigator.pushNamed(
                    context,
                    RouteNames.lemur_addressInputScreen ,
                  );
                },
                onBack: () {
                  Navigator.pop(context);
                },
                isOnBack: true,
              ),

              AddBioInputField(),
            ],
          ),
        ),
      ),
    );
  }
}
