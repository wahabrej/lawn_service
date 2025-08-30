import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:image_picker/image_picker.dart';
import 'package:lawn_lemur/cors/constants/api_endpoints.dart';
import 'package:lawn_lemur/cors/routes/route_names.dart';
import 'package:lawn_lemur/cors/services/stripe_account_id_storage.dart';
import 'package:lawn_lemur/cors/services/token_storage.dart';
import 'package:lawn_lemur/cors/services/user_id_storage.dart';
import 'package:lawn_lemur/cors/services/user_name_storage.dart';
import 'package:lawn_lemur/cors/services/user_type_storage.dart';
import 'package:lawn_lemur/lemur/presentation/view/profile/widget/profile_menu.dart';
import 'package:lawn_lemur/lemur/presentation/view/widgets/primary_outline_button.dart';
import 'package:lawn_lemur/homeowner/presentation/viewmodels/profile/profile_viewmodel.dart';
import 'package:lawn_lemur/homeowner/presentation/viewmodels/check_user/check_user_viewmodel.dart';
import 'package:provider/provider.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import '../../../../cors/theme/app_colors.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  File? _imageFile;

  @override
  void initState() {
    super.initState();
    // Trigger fetch on startup
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<CheckUserViewModel>(context, listen: false).checkUser();
    });
  }

  Future<void> _pickImage() async {
    final pickedFile = await ImagePicker().pickImage(
      source: ImageSource.gallery,
      imageQuality: 80,
    );

    if (pickedFile != null) {
      setState(() {
        _imageFile = File(pickedFile.path);
      });

      final profileViewmodel = Provider.of<ProfileViewmodel>(context, listen: false);
      await profileViewmodel.updateProfile(avatarFile: _imageFile);

      if (profileViewmodel.errorMessage != null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(profileViewmodel.errorMessage!)),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Profile image updated successfully')),
        );
        Provider.of<CheckUserViewModel>(context, listen: false).checkUser();
      }
    }
  }

  Future<void> _logout() async {
    TokenStorage tokenStorage = TokenStorage();
    UserIdStorage userIdStorage = UserIdStorage();
    UserTypeStorage userTypeStorage = UserTypeStorage();
    StripeAccountIdStorage stripeAccountIdStorage = StripeAccountIdStorage();
    UserNameStorage userNameStorage = UserNameStorage();

    await tokenStorage.clearToken();
    await userIdStorage.clearUserId();
    await userTypeStorage.clearUserType();
    await stripeAccountIdStorage.clearStripeAccountId();
    await userNameStorage.clearUserName();

    final GoogleSignIn googleSignIn = GoogleSignIn();
    await googleSignIn.signOut();

    Navigator.pushNamed(context, RouteNames.lemur_loginScreen);
  }

  @override
  Widget build(BuildContext context) {
    return Consumer2<CheckUserViewModel, ProfileViewmodel>(
      builder: (context, checkUserViewModel, profileViewmodel, child) {
        return Scaffold(
          appBar: AppBar(
            surfaceTintColor: Colors.transparent,
            elevation: 0,
            backgroundColor: Colors.transparent,
            automaticallyImplyLeading: false,
            title: const Text('Profile'),
            centerTitle: true,
          ),
          body: checkUserViewModel.isLoading || profileViewmodel.isLoading
              ? Center(
            child: LoadingAnimationWidget.staggeredDotsWave(
              color: AppColors.buttonColor, // Match theme
              size: 40.w,
            ),
          )
              : Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Center(
                    child: Stack(
                      clipBehavior: Clip.none,
                      children: [
                        ClipOval(
                          child: _imageFile != null
                              ? Image.file(
                            _imageFile!,
                            height: 100.h,
                            width: 100.w,
                            fit: BoxFit.cover,
                          )
                              : checkUserViewModel.avatarUrl?.isNotEmpty == true
                              ? Image.network(
                            '${ApiEndpoints.baseUrl}/uploads/images/${checkUserViewModel.avatarUrl}',
                            height: 100.h,
                            width: 100.w,
                            fit: BoxFit.cover,
                            loadingBuilder: (context, child, loadingProgress) {
                              if (loadingProgress == null) return child;
                              return LoadingAnimationWidget.staggeredDotsWave(
                                color: AppColors.buttonColor, // Match theme
                                size: 40.w,
                              );
                            },
                            errorBuilder: (context, error, stackTrace) {
                              return Image.asset(
                                'assets/images/user_3.png',
                                height: 100.h,
                                width: 100.w,
                                fit: BoxFit.cover,
                              );
                            },
                          )
                              : Image.asset(
                            'assets/images/user_3.png',
                            height: 100.h,
                            width: 100.w,
                            fit: BoxFit.cover,
                          ),
                        ),
                        Positioned(
                          bottom: -1,
                          right: 7,
                          child: GestureDetector(
                            onTap: _pickImage,
                            child: Image.asset(
                              "assets/icons/edit.png",
                              height: 30.h,
                              width: 30.w,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 24.h),
                  Text(
                    checkUserViewModel.name?.isNotEmpty == true
                        ? checkUserViewModel.name!
                        : "User",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20.sp),
                  ),
                  SizedBox(height: 23.h),
                  const ProfileMenu(),
                  SizedBox(height: 16.h),
                  PrimaryOutlineButton(text: "Logout", onPressed: _logout),
                  SizedBox(height: 20.h),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}