import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:image_picker/image_picker.dart';
import 'package:lawn_lemur/cors/routes/route_names.dart';
import 'package:lawn_lemur/cors/services/stripe_account_id_storage.dart';
import 'package:lawn_lemur/cors/services/user_id_storage.dart';
import 'package:lawn_lemur/cors/services/user_type_storage.dart';
import 'package:lawn_lemur/cors/services/token_storage.dart';
import 'package:lawn_lemur/homeowner/presentation/view/profile/widget/voucher_card.dart';
import 'package:lawn_lemur/homeowner/presentation/view/profile/widget/profile_menu.dart';
import 'package:lawn_lemur/cors/constants/api_endpoints.dart';
import 'package:lawn_lemur/homeowner/presentation/viewmodels/profile/profile_viewmodel.dart';
import '../../viewmodels/check_user/check_user_viewmodel.dart';
import '../widgets/primary_outline_button.dart';
import 'package:provider/provider.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  File? _profileImage;

  @override
  void initState() {
    super.initState();
    // Trigger API call when the screen initializes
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
        _profileImage = File(pickedFile.path);
      });

      // Access the ProfileViewmodel using Provider
      final profileViewmodel = Provider.of<ProfileViewmodel>(context, listen: false);

      // Call updateProfile with the selected avatar image
      await profileViewmodel.updateProfile(avatarFile: _profileImage);

      // Handle the response from updateProfile
      if (profileViewmodel.errorMessage != null) {
        // Show error message if the update fails
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(profileViewmodel.errorMessage!)),
        );
      } else {
        // Show success message
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Profile image updated successfully')),
        );

        // Refresh CheckUserViewModel to reflect updated avatar
        Provider.of<CheckUserViewModel>(context, listen: false).checkUser();
      }
    }
  }

  Future<void> _logout() async {
    TokenStorage tokenStorage = TokenStorage();
    UserIdStorage userIdStorage = UserIdStorage();
    UserTypeStorage userTypeStorage = UserTypeStorage();
    StripeAccountIdStorage stripeAccountIdStorage = StripeAccountIdStorage();
    await tokenStorage.clearToken();
    await userIdStorage.clearUserId();
    await userTypeStorage.clearUserType();
    await stripeAccountIdStorage.clearStripeAccountId();
    final GoogleSignIn googleSignIn = GoogleSignIn();
    await googleSignIn.signOut();
    Navigator.pushNamed(context, RouteNames.lemur_loginScreen);
  }

  @override
  Widget build(BuildContext context) {
    return Consumer2<CheckUserViewModel, ProfileViewmodel>(
      builder: (context, checkUserViewModel, profileViewmodel, child) {
        // Debug logging to verify view model values in the UI
        debugPrint("Name in UI: ${checkUserViewModel.name}");
        debugPrint("Avatar URL in UI: ${checkUserViewModel.avatarUrl}");
        debugPrint("Full Image URL: ${ApiEndpoints.baseUrl}/uploads/images/${checkUserViewModel.avatarUrl}");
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
              ? const Center(child: CircularProgressIndicator())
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
                          child: _profileImage != null
                              ? Image.file(
                            _profileImage!,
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
                              return const CircularProgressIndicator();
                            },
                            errorBuilder: (context, error, stackTrace) {
                              debugPrint("Image load error: $error");
                              return Image.asset(
                                'assets/images/user.png',
                                height: 100.h,
                                width: 100.w,
                                fit: BoxFit.cover,
                              );
                            },
                          )
                              : Image.asset(
                            'assets/images/user.png',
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
                    checkUserViewModel.name?.isNotEmpty == true ? checkUserViewModel.name! : "Mary Freund",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20.sp),
                  ),
                  SizedBox(height: 8.h),
                  VoucherCard(),
                  SizedBox(height: 23.h),
                  ProfileMenu(),
                  SizedBox(height: 16.h),
                  PrimaryOutlineButton(
                    text: "Logout",
                    onPressed: _logout,
                  ),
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