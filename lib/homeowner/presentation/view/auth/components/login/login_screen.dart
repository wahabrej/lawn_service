import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lawn_lemur/lemur/presentation/viewmodels/lemur_Auth/lemur_login_screen_provider.dart';
import 'package:provider/provider.dart';
import '../../../../../../cors/routes/route_names.dart';
import '../../../../../../cors/services/user_type_storage.dart';
import '../../../../../../cors/theme/app_colors.dart';
import '../../../../../../di/injection.dart';
import '../../../../../../lemur/presentation/view/auth/components/create_account/Widget/social_media.dart';
import '../../../../viewmodels/auth/login_provider.dart';
import '../../../widgets/custom_text_field.dart';
import '../../../widgets/primary_button.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});

  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => getIt<LemurLoginScreenProvider>(), // Use LoginProvider
      child: Scaffold(
        backgroundColor: const Color(0xffFFFFFF),
        body: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 24.h),
            child: SingleChildScrollView(
              child: Consumer<LemurLoginScreenProvider>(
                builder: (context, provider, _) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(
                        child: Text(
                          "Welcome",
                          style: TextStyle(
                            fontSize: 28.sp,
                            color: AppColors.textPrimary,
                            fontWeight: FontWeight.w600,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                      SizedBox(height: 10.h),
                      Center(
                        child: Text(
                          "Login to continue l",
                          style: TextStyle(
                            fontSize: 16.sp,
                            color: AppColors.textSecondary,
                            fontWeight: FontWeight.w400,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                      SizedBox(height: 48.h),
                      Text("Email", style: _labelStyle()),
                      SizedBox(height: 10.h),
                      CustomTextField(
                        controller: emailController,
                        hintText: 'Type your email',
                        keyboardType: TextInputType.emailAddress,
                      ),
                      SizedBox(height: 20.h),
                      Text("Password", style: _labelStyle()),
                      SizedBox(height: 10.h),
                      CustomTextField(
                        controller: passwordController,
                        hintText: '**************',
                        obscureText: true,
                        keyboardType: TextInputType.visiblePassword,
                        maxLines: 1,
                      ),
                      SizedBox(height: 8.h),
                      Align(
                        alignment: Alignment.topRight,
                        child: GestureDetector(
                          onTap: () {
                            Navigator.pushNamed(
                              context,
                              RouteNames.verifyOtpScreen,
                            );
                          },
                          child: Text(
                            "Forgot Password?",
                            style: TextStyle(
                              color: AppColors.link,
                              fontWeight: FontWeight.w400,
                              fontSize: 16.sp,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 60.h),
                      provider.isLoading
                          ? const Center(child: CircularProgressIndicator())
                          : PrimaryButton(
                        text: 'Login',
                        onPressed: () async {
                          try {
                            final email = emailController.text.trim();
                            final password = passwordController.text.trim();

                            if (email.isEmpty || password.isEmpty) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text("Please fill in all fields"),
                                  backgroundColor: Colors.red,
                                ),
                              );
                              return;
                            }

                            final success = await provider.lemurLogin(email, password);

                            UserTypeStorage _userTypeStorage = UserTypeStorage();
                            final role = provider.role ?? 'unknown';

                            debugPrint("The user role is: $role");

                            if (success) {

                              if (role == 'user') {
                                Navigator.pushReplacementNamed(
                                  context,
                                  RouteNames.parentScreens,
                                );
                              } else if (role == 'worker') {
                                Navigator.pushReplacementNamed(
                                  context,
                                  RouteNames.lemur_parentScreens,
                                );
                              } else {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text("Invalid role. Please try again."),
                                    backgroundColor: Colors.red,
                                  ),
                                );
                              }
                            }
                          } catch (e) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(e.toString().replaceFirst("Exception: ", "")),
                                backgroundColor: Colors.red,
                              ),
                            );
                          }
                        },
                      ),
                      const SocialMedia(),
                    ],
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }

  TextStyle _labelStyle() => TextStyle(
    color: AppColors.textPrimary,
    fontSize: 16.sp,
    fontWeight: FontWeight.w500,
  );
}