import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lawn_lemur/cors/utils/app_utils.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart'; // Import the url_launcher package
import '../../../viewmodels/customer_support/customer_support_viewmodel.dart';
import '../../widgets/custom_text_field.dart';
import '../../widgets/primary_button.dart';
import '../../widgets/primary_outline_button.dart';

class CustomerSupportScreen extends StatelessWidget {
  const CustomerSupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => CustomerSupportViewModel(),
      child: Consumer<CustomerSupportViewModel>(
        builder: (context, viewModel, _) {
          // Controllers for the input fields
          final TextEditingController nameController = TextEditingController();
          final TextEditingController emailController =
              TextEditingController(); // Updated to emailController
          final TextEditingController messageController =
              TextEditingController();

          return Scaffold(
            appBar: AppBar(
              backgroundColor: Colors.transparent,
              title: Text(
                'Customer Support',
                style: TextStyle(
                  color: Color(0xff070707),
                  fontWeight: FontWeight.w600,
                  fontSize: 18.sp,
                ),
              ),
              centerTitle: true,
            ),
            body: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Need Help?",
                    style: TextStyle(
                      color: const Color(0Xff070707),
                      fontSize: 24.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 8.h),
                  Text(
                    "We're sorry to hear that something's wrong. Please select a problem to continue.",
                    style: TextStyle(
                      color: const Color(0Xff4A4C56),
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  SizedBox(height: 20.h),
                  // PrimaryOutlineButton(
                  //   text: "Request a Refund or Dispute",
                  //   onPressed: () {},
                  // ),
                  // SizedBox(height: 32.h),
                  Text(
                    "Contact Support",
                    style: TextStyle(
                      fontSize: 20.sp,
                      fontWeight: FontWeight.w600,
                      color: const Color(0xff070707),
                    ),
                  ),
                  SizedBox(height: 20.h),

                  Text("Name*", style: _labelStyle()),
                  SizedBox(height: 8.h),
                  CustomTextField(
                    hintText: 'Enter your name',
                    controller: nameController, // Use the controller for name
                  ),

                  SizedBox(height: 16.h),
                  Text("Email*", style: _labelStyle()), // Changed to "Email"
                  SizedBox(height: 8.h),
                  CustomTextField(
                    hintText: 'Enter your email',
                    controller: emailController, // Use the controller for email
                    keyboardType:
                        TextInputType
                            .emailAddress, // Make sure it's for email input
                  ),

                  SizedBox(height: 16.h),
                  Text("Message*", style: _labelStyle()),
                  SizedBox(height: 8.h),
                  CustomTextField(
                    hintText: 'Write your message.....',
                    controller: messageController,
                    // Use the controller for message
                    maxLines: 4,
                  ),

                  SizedBox(height: 24.h),
                  viewModel.isLoading
                      ? Center(child: CircularProgressIndicator())
                      : PrimaryButton(
                        text: "Send Message",
                        onPressed: () {
                          // Get the data from the controllers
                          final name = nameController.text.trim();
                          final email =
                              emailController.text
                                  .trim(); // Use email from input
                          final issue = messageController.text.trim();

                          if (name.isEmpty || email.isEmpty || issue.isEmpty) {
                            // If any field is empty, show an error message
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('All fields are required.'),
                              ),
                            );
                            return;
                          }

                          // Call the submit function
                          viewModel.submitSupportRequest(
                            name: name,
                            email: email, // Pass the email from the input
                            issue: issue,
                            context: context,
                          );
                        },
                      ),

                  SizedBox(height: 32.h),
                  Text(
                    textAlign: TextAlign.start,
                    "Prefer Email?",
                    style: TextStyle(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w600,
                      color: Color(0xff070707),
                    ),
                  ),
                  SizedBox(height: 8.h),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10.r),
                        ),
                        backgroundColor: const Color(0xff1877F2),
                        padding: EdgeInsets.symmetric(vertical: 14.h),
                      ),
                      onPressed: () {
                        _launchEmailApp(
                          context,
                        ); // Pass context to handle errors
                      },
                      child: Text(
                        "Email us Directly",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w500,
                          fontSize: 16.sp,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  TextStyle _labelStyle() {
    return TextStyle(
      fontSize: 14.sp,
      fontWeight: FontWeight.w500,
      color: const Color(0xff070707),
    );
  }

  // Method to launch the email app
  Future<void> _launchEmailApp(BuildContext context) async {
    final email = AppUtils.contactSupportEmail;
    final subject = Uri.encodeComponent('Customer Support');
    final body = Uri.encodeComponent('I need help with:');
    final mailtoUrl = 'mailto:$email?subject=$subject&body=$body';

    try {
      final canLaunchResult = await canLaunch(mailtoUrl);
      if (canLaunchResult) {
        await launch(mailtoUrl);
      } else {
        throw 'No email client found on the device';
      }
    } catch (e) {
      print('Error: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not launch the email app.')),
      );
    }
  }
}
