import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lawn_lemur/cors/services/user_type_storage.dart';
import 'package:provider/provider.dart';

import '../../../../../../cors/routes/route_names.dart';
import '../../../../../../cors/theme/app_colors.dart';
import '../../../../../../homeowner/presentation/view/auth/components/create_account/Widget/social_media.dart';
import '../../../../../../homeowner/presentation/view/widgets/custom_text_field.dart';
import '../../../../../../homeowner/presentation/view/widgets/primary_button.dart';
import '../../../../viewmodels/lemur_Auth/lemur_login_screen_provider.dart';
import '../../../widgets/dynamic_rich_text_link.dart';

class LemurLoginScreen extends StatelessWidget {
  LemurLoginScreen({super.key});

  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final ValueNotifier<bool> _passwordVisible = ValueNotifier<bool>(false);

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => LemurLoginScreenProvider(),
      child: Scaffold(
        backgroundColor: Colors.white,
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
                          "Login to continue lemu",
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
                        controller: _emailController,
                        hintText: 'Type your email',
                        keyboardType: TextInputType.emailAddress,
                      ),
                      SizedBox(height: 20.h),
                      Text("Password", style: _labelStyle()),
                      SizedBox(height: 10.h),
                      ValueListenableBuilder<bool>(
                        valueListenable: _passwordVisible,
                        builder: (context, visible, _) {
                          return CustomTextField(
                            controller: _passwordController,
                            hintText: '**************',
                            obscureText: !visible,
                            keyboardType: TextInputType.visiblePassword,
                            maxLines: 1,
                            suffixIcon: IconButton(
                              icon: Icon(
                                visible
                                    ? Icons.visibility
                                    : Icons.visibility_off,
                                color: Colors.grey,
                              ),
                              onPressed: () {
                                _passwordVisible.value = !visible;
                              },
                            ),
                          );
                        },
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
                            "Forgot Password ?",
                            style: TextStyle(
                              color: AppColors.link,
                              fontWeight: FontWeight.w400,
                              fontSize: 16.sp,
                            ),
                          ),
                        ),
                      ),
                      if (provider.errorMessage != null) ...[
                        SizedBox(height: 16.h),
                        Text(
                          "Login failed",
                          style: TextStyle(color: Colors.red, fontSize: 14.sp),
                          textAlign: TextAlign.center,
                        ),
                      ],
                      SizedBox(height: 60.h),
                      provider.isLoading
                          ? const Center(child: CircularProgressIndicator())
                          : PrimaryButton(
                        text: 'Login',
                        onPressed: () async {
                          final email = _emailController.text.trim();
                          final password = _passwordController.text.trim();
                          final success = await provider.lemurLogin(
                            email,
                            password,
                          );

                          // Get role from the provider, but check for null
                          final role = provider.role ?? 'unknown';

                          debugPrint("The user role is: $role");

                          if (success) {
                            // After successful login, handle role-based redirection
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
                                SnackBar(
                                  content: Text("Invalid role. Please try again."),
                                  backgroundColor: Colors.red,
                                ),
                              );
                            }
                          }
                        },
                      ),
                      SizedBox(height: 24.h),
                      SocialMedia(),
                    //  SizedBox(height: 24.h),
                      Center(
                        child: DynamicRichTextLink(
                          regularText: "Don't have an account? ",
                          linkText: "Sign Up",
                          onTap: () {
                            Navigator.pushNamed(
                              context,
                              RouteNames.lemur_registerScreen,
                            );
                          },
                        ),
                      ),
                      SizedBox(height: 20.h),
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
