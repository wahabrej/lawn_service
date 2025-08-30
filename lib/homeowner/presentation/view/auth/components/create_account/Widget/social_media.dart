import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:lawn_lemur/cors/routes/route_names.dart';
import '../../../../../../../cors/theme/app_colors.dart';
import '../../../../../../../lemur/presentation/view/widgets/dynamic_rich_text_link.dart';
import '../../../../../viewmodels/auth/google_auth_provider.dart';

class SocialMedia extends StatelessWidget {
  const SocialMedia({super.key});

  @override
  Widget build(BuildContext context) {
    final googleSignInProvider = Provider.of<GoogleSignInProvider>(context);

    return Column(
      children: [
        SizedBox(height: 17.h),
        Row(
          children: [
            Expanded(child: Divider(thickness: 1, color: Colors.grey.shade300)),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 8.w),
              child: Text(
                "Or Join With",
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w400,
                  color: Color(0xffA5A5AB),
                ),
              ),
            ),
            Expanded(child: Divider(thickness: 1, color: Colors.grey.shade300)),
          ],
        ),
        SizedBox(height: 20.h),
        // Social Media Icons
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: InkWell(
            onTap: () async {
              final role = await _showRoleSelectionDialog(context);
              if (role != null) {
                // Step 1: Perform Google Sign-In
                await googleSignInProvider.signInWithGoogle(role);

                // Step 2: Check if the user is signed in
                User? user = FirebaseAuth.instance.currentUser;

                if (user != null) {
                  // Step 3: If signed in, print user details
                  print('User Email: ${user.email}');
                  print('User Name: ${user.displayName}');
                  print('User Role: $role');

                  // Step 4: Navigate to the appropriate parent screen based on role
                  if (role == 'user') {
                    Navigator.pushNamed(
                      context,
                      RouteNames.parentScreens,
                      arguments: role,
                    );
                  } else {
                    Navigator.pushNamed(
                      context,
                      RouteNames.lemur_parentScreens,
                      arguments: role,
                    );
                  }
                } else {
                  // Handle sign-in failure
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text("Google sign-in failed. Please try again."),
                      backgroundColor: Colors.red,
                    ),
                  );
                }
              }
            },
            borderRadius: BorderRadius.circular(32.r),
            child: Ink(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
              decoration: BoxDecoration(
                border: Border.all(color: Color(0xffdcd7d7)),
                borderRadius: BorderRadius.circular(32.r),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    'assets/icons/google.png',
                    height: 25.h,
                    width: 25.h,
                  ),
                  SizedBox(width: 10.w),
                  Text(
                    "Sign in with Google",
                    style: TextStyle(
                      color: Color(0xff404148),
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),

        SizedBox(height: 24.h),

        // Sign In Text

        // DynamicRichTextLink(
        //   regularText: "Already have an account? ",
        //   linkText: "Sign Up",
        //   onTap: () {
        //     Navigator.pushNamed(
        //       context,
        //       RouteNames.registerScreen,
        //     );
        //   },
        // ),



        // RichText(
        //   text: TextSpan(
        //     children: [
        //       TextSpan(
        //         text: "Already have an account? ",
        //         style: TextStyle(fontSize: 14.sp, color: AppColors.textPrimary),
        //       ),
        //       TextSpan(
        //         text: "Sign Up",
        //         style: TextStyle(
        //           fontSize: 14.sp,
        //           color: AppColors.link,
        //           fontWeight: FontWeight.w500,
        //           decoration:
        //               TextDecoration.underline, // Optional for link style
        //         ),
        //         recognizer:
        //             TapGestureRecognizer()
        //               ..onTap = () {
        //                 Navigator.pushNamed(
        //                   context,
        //                   RouteNames.registerScreen,
        //                 );
        //               },
        //       ),
        //     ],
        //   ),
        // ),




      ],
    );
  }

  Future<String?> _showRoleSelectionDialog(BuildContext context) async {
    String? selectedRole;

    return showDialog<String>(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          elevation: 5,
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Select Role',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                ),
                SizedBox(height: 20),

                // Role selection options
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(
                    "User",
                    style: TextStyle(fontWeight: FontWeight.w500, fontSize: 16),
                  ),
                  tileColor: Colors.blue.shade50,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  onTap: () {
                    selectedRole = "user";
                    Navigator.pop(
                      context,
                      selectedRole,
                    ); // Close dialog and return value
                  },
                ),
                Divider(thickness: 1, color: Colors.grey.shade300),

                ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(
                    "Worker",
                    style: TextStyle(fontWeight: FontWeight.w500, fontSize: 16),
                  ),
                  tileColor: Colors.green.shade50,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  onTap: () {
                    selectedRole = "worker";
                    Navigator.pop(
                      context,
                      selectedRole,
                    ); // Close dialog and return value
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
