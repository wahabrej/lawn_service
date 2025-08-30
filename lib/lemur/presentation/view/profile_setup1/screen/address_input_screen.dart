import 'package:flutter/material.dart';

import '../../../../../cors/routes/route_names.dart';
import '../widgets/add_address_form.dart';
import '../widgets/profile_setup_progress.dart';

class AddressInputScreen extends StatelessWidget {
  const AddressInputScreen({super.key});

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
                    RouteNames.lemur_addLawnPhotoScreen,
                  );
                },
                onBack: () {
                  Navigator.pop(context);
                },
                isOnBack: true,
              ),

              AddAddressForm(),
            ],
          ),
        ),
      ),
    );
  }
}
