import 'dart:io';
import 'package:flutter/material.dart';
import 'package:lawn_lemur/cors/routes/route_names.dart';
import 'package:lawn_lemur/homeowner/presentation/view/widgets/custom_app_bar.dart';
import 'package:provider/provider.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../cors/constants/api_endpoints.dart';
import '../../../../../lemur/presentation/view/widgets/primary_button.dart';
import '../../../viewmodels/edit_job_post/edit_service_view_model.dart';
import '../../../viewmodels/single_service/single_service_viewmodel.dart';
import 'widgets/lawn_care_form.dart';
import 'widgets/selected_photo_widget.dart';

class EditPostScreen extends StatelessWidget {
  const EditPostScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final singleServiceViewModel = Provider.of<SingleServiceViewModel>(context, listen: false);
    final jobId = singleServiceViewModel.jobId;
    final baseUrl = ApiEndpoints.baseUrl;

    return ChangeNotifierProvider(
      create: (_) => EditServiceViewModel(jobId: jobId!, baseUrl: baseUrl),
      child: Scaffold(
        appBar: CustomAppBar(title: "Edit Job Post"),
        body: Consumer<EditServiceViewModel>(
          builder: (_, vm, __) => SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  SelectedPhotoWidget(
                    imagePath: vm.photoFile?.path ?? 'assets/images/no_image.jpg',
                    height: 180,
                    onImagePicked: (File f) => vm.setPhoto(f),
                  ),
                  LawnCareForm(
                    addressController: TextEditingController(text: vm.address),
                    jobDescriptionController: TextEditingController(text: vm.jobDescription),
                    priceController: TextEditingController(text: vm.price),
                    lawnSize: vm.lawnSize,
                    selectedDate: vm.date,
                    onAddressChanged: vm.setAddress,
                    onDescriptionChanged: vm.setJobDescription,
                    onPriceChanged: vm.setPrice,
                    onSizeChanged: vm.setLawnSize,
                    onDatePicked: vm.setDate,
                  ),
                  SizedBox(height: 20.h),
                  if (vm.message != null)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      child: Text(
                        vm.message!,
                        style: TextStyle(
                          color: vm.message!.toLowerCase().contains("success")
                              ? Colors.green
                              : Colors.red,
                        ),
                      ),
                    ),
                  PrimaryButton(
                    text: vm.isLoading ? 'Saving...' : 'Save Changes',
                    onPressed: vm.isLoading
                        ? () {}
                        : () async {
                      await vm.submit();
                      Navigator.of(context).pushReplacementNamed(RouteNames.parentScreen);
                    },

                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
