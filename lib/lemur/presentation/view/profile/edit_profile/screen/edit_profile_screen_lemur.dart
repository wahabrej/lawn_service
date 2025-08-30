import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lawn_lemur/cors/routes/route_names.dart';

import '../../../../../../cors/theme/app_colors.dart';
import '../../../../../../homeowner/presentation/viewmodels/profile/profile_viewmodel.dart';
import '../../../widgets/primary_button.dart';
import '../widgets/edit_profile_form.dart';

import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';

import '../widgets/photo_upload_widget.dart';


class EditProfileScreenLemur extends StatefulWidget {
  const EditProfileScreenLemur({super.key});

  @override
  State<EditProfileScreenLemur> createState() => _EditProfileScreenLemurState();
}

class _EditProfileScreenLemurState extends State<EditProfileScreenLemur> {
  final nameController = TextEditingController();
  final addressController = TextEditingController();
  final bioController = TextEditingController();
  final passwordController = TextEditingController();
  File? avatarFile;
  File? lawnPhotoFile;

  Future<void> _pickImage(Function(File) onImagePicked) async {
    final pickedFile = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      onImagePicked(File(pickedFile.path));
    }
  }

  @override
  Widget build(BuildContext context) {
    final profileVM = Provider.of<ProfileViewmodel>(context);

    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: Text(
          'Edit Profile',
          style: TextStyle(
            color: Color(0xff070707),
            fontWeight: FontWeight.w600,
            fontSize: 18.sp,
          ),
        ),
        centerTitle: true,
        elevation: 0,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          EditProfileForm(
            nameController: nameController,
            addressController: addressController,
            bioController: bioController,
       //     passwordController: passwordController,
          ),
          // PhotoUploadWidget(
          //   title: "Profile Photo",
          //   imagePath: avatarFile?.path,
          //   onUploadTap: () => _pickImage((file) => setState(() => avatarFile = file)),
          // ),
          PhotoUploadWidget(
            title: "Lawn Photo",
            imagePath: lawnPhotoFile?.path,
            onUploadTap: () => _pickImage((file) => setState(() => lawnPhotoFile = file)),
          ),
          Spacer(),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: PrimaryButton(
              text: profileVM.isLoading ? "Submitting..." : "Submit",
              onPressed: () async {
                await profileVM.updateProfile(
                  name: nameController.text,
                  address: addressController.text,
                  password: passwordController.text,
                  bio: bioController.text,
                  avatarFile: avatarFile,
                  lawnPhotoFile: lawnPhotoFile,
                );

                if (profileVM.errorMessage == null) {
                  Navigator.pushNamed(context, RouteNames.lemur_parentScreens);
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(profileVM.errorMessage!)),
                  );
                }
              },
            ),
          ),
          SizedBox(height: 20.h),
        ],
      ),
    );
  }
}
