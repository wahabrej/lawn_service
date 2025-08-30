import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../../../../../cors/routes/route_names.dart';
import '../../../../../../cors/theme/app_colors.dart';
import '../../../../../../lemur/presentation/view/widgets/dynamic_rich_text_link.dart';
import '../../../../viewmodels/auth/owner_signup_screen_provider.dart';
import '../../../../viewmodels/auth/register_provider.dart';
import '../../../widgets/custom_text_field.dart';
import '../../../widgets/primary_button.dart';
import 'Widget/social_media.dart';

class RegisterScreen extends StatelessWidget {
  RegisterScreen({super.key});

  final ValueNotifier<bool> agreedToTerms = ValueNotifier(false);
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final registerProvider = Provider.of<RegisterProvider>(context);

    return Scaffold(
      backgroundColor: const Color(0xffFFFFFF),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 24.h),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Text(
                    "Create Account",
                    style: TextStyle(
                      fontSize: 28.sp,
                      color: AppColors.textPrimary,
                      fontWeight: FontWeight.w600,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                SizedBox(height: 48.h),

                Text("Name", style: _labelStyle()),
                SizedBox(height: 10.h),
                CustomTextField(hintText: 'John Cena', controller: nameController),
                SizedBox(height: 20.h),

                Text("Email", style: _labelStyle()),
                SizedBox(height: 10.h),
                CustomTextField(
                  hintText: 'Type your email',
                  controller: emailController,
                  keyboardType: TextInputType.emailAddress,
                ),
                SizedBox(height: 20.h),

                Text("Password", style: _labelStyle()),
                SizedBox(height: 10.h),
                Consumer<OwnerSignupScreenProvider>(
                  builder: (context, provider, child) {
                    return CustomTextField(
                      hintText: '**************',
                      controller: passwordController,
                      obscureText: !provider.isvisible,
                      keyboardType: TextInputType.visiblePassword,
                      suffixIcon: IconButton(
                        icon: Icon(
                          provider.isvisible
                              ? Icons.visibility
                              : Icons.visibility_off,
                          color: Colors.grey,
                        ),
                        onPressed: provider.togglePasswordVisibility,
                      ),
                    );
                  },
                ),
                SizedBox(height: 4.h),

                Transform.translate(
                  offset: const Offset(-10, 0),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      ValueListenableBuilder<bool>(
                        valueListenable: agreedToTerms,
                        builder: (context, value, _) => Theme(
                          data: Theme.of(context).copyWith(
                            checkboxTheme: CheckboxThemeData(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(3.r),
                              ),
                            ),
                          ),
                          child: Checkbox(
                            activeColor: AppColors.buttonColor,
                            checkColor: AppColors.white,
                            value: value,
                            onChanged: (val) =>
                            agreedToTerms.value = val ?? false,
                          ),
                        ),
                      ),
                      Flexible(
                        child: RichText(
                          text: TextSpan(
                            children: [
                              TextSpan(
                                text: ' Agree with ',
                                style: TextStyle(
                                  color: AppColors.textPrimary,
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                              TextSpan(
                                text: 'Terms & Condition',
                                style: TextStyle(
                                  color: AppColors.link,
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 90.h),

                registerProvider.isLoading
                    ? Center(child: CircularProgressIndicator())
                    : PrimaryButton(
                  text: "Sign Up",
                  emailController: emailController,  // Pass emailController as a parameter
                  onPressed: () async {
                    // You can access the controller here
                    print('Email entered: ${emailController.text.trim()}');

                    // Your existing code to handle the registration
                    if (!agreedToTerms.value) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Please agree to terms')),
                      );
                      return;
                    }

                    await registerProvider.register(
                      name: nameController.text.trim(),
                      email: emailController.text.trim(),
                      password: passwordController.text.trim(),
                      role: 'user',
                    );

                    if (registerProvider.error != null) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                            backgroundColor: Colors.red,
                            content: Text("Sign Up Failed",textAlign: TextAlign.center,)),
                      );
                    } else {
                      Navigator.pushNamed(
                        context,
                        RouteNames.otpScreenHomeOwner,
                        arguments: {'emailController': emailController},  // Passing a map with the OTP code
                      );
                    }
                  },
                )
                ,

                const SocialMedia(),
               // SizedBox(height: 20.h),
                Center(
                  child: DynamicRichTextLink(
                    regularText: "Already have an account? ",
                    linkText: "Sign In",
                    onTap: () {
                      Navigator.pushNamed(
                        context,
                        RouteNames.loginScreen,
                      );
                    },
                  ),
                ),
              ],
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