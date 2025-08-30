import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'package:lawn_lemur/homeowner/presentation/viewmodels/profile/profile_viewmodel.dart';
import 'package:provider/provider.dart';
import '../../../../../../cors/routes/route_names.dart';
import '../../../../../../cors/theme/app_colors.dart';
import '../../../widgets/primary_button.dart';
import '../widgets/edit_profile_form.dart';
import '../widgets/photo_upload_widget.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  _EditProfileScreenState createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController addressController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  File? _avatarImageFile;
  File? _lawnPhotoFile;

  final ImagePicker _picker = ImagePicker();

  @override
  void dispose() {
    nameController.dispose();
    addressController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  Future<void> _pickImage(bool isAvatar) async {
    final picked = await _picker.pickImage(source: ImageSource.gallery);
    if (picked != null) {
      setState(() {
        if (isAvatar) {
          _avatarImageFile = File(picked.path);
        } else {
          _lawnPhotoFile = File(picked.path);
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => ProfileViewmodel()..init(),
      child: Scaffold(
        resizeToAvoidBottomInset: true,
        backgroundColor: AppColors.background,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          title: Text(
            'Edit Profile',
            style: TextStyle(
              color: const Color(0xff070707),
              fontWeight: FontWeight.w600,
              fontSize: 18.sp,
            ),
          ),
          centerTitle: true,
          elevation: 0,
        ),
        body: Consumer<ProfileViewmodel>(
          builder: (context, viewModel, child) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                EditProfileForm(
                  nameController: nameController,
                  addressController: addressController,
                  passwordController: passwordController,
                ),
                SizedBox(height: 20.h),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  child: Column(
                    children: [
                      // PhotoUploadWidget(
                      //   title: "Upload Avatar",
                      //   onTap: () => _pickImage(true),
                      //   imageFile: _avatarImageFile,
                      // ),
                      // SizedBox(height: 12.h),
                      PhotoUploadWidget(
                        title: "Upload Lawn Photo",
                        onTap: () => _pickImage(false),
                        imageFile: _lawnPhotoFile,
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 20.h),
                Spacer(),
                if (viewModel.isLoading)
                  Center(child: CircularProgressIndicator()),
                if (viewModel.errorMessage != null)
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20.w),
                    child: Text(
                      viewModel.errorMessage!,
                      style: TextStyle(color: Colors.red, fontSize: 14.sp),
                    ),
                  ),
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: PrimaryButton(
                    text: "Submit",
                    onPressed: () {
                      if (!viewModel.isLoading) {
                        viewModel
                            .updateProfile(
                          name: nameController.text,
                          address: addressController.text,
                          password: passwordController.text,
                          avatarFile: _avatarImageFile,
                          lawnPhotoFile: _lawnPhotoFile,
                        )
                            .then((_) {
                          if (viewModel.errorMessage == null) {
                            Navigator.pushNamed(context, RouteNames.parentScreens);
                          }
                        });
                      }
                    },
                  ),
                ),
                SizedBox(height: 20.h),
              ],
            );
          },
        ),
      ),
    );
  }
}
