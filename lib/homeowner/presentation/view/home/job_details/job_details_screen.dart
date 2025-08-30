import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lawn_lemur/cors/utils/app_utils.dart';
import 'package:provider/provider.dart';

import '../../../../../cors/routes/route_names.dart';
import '../../../../../cors/constants/api_endpoints.dart';
import '../../../viewmodels/single_service/single_service_viewmodel.dart';
import '../../widgets/primary_outline_button.dart';
import '../job_profile_detail/widget/about_lemur.dart';
import '../job_profile_detail/widget/review_widget.dart';

class JobDetailsScreen extends StatefulWidget {
  const JobDetailsScreen({super.key});

  @override
  _JobDetailsScreenState createState() => _JobDetailsScreenState();
}

class _JobDetailsScreenState extends State<JobDetailsScreen> {
  @override
  void initState() {
    super.initState();
    // Fetch reviews after the first frame is built
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final viewModel = Provider.of<SingleServiceViewModel>(
        context,
        listen: false,
      );
      if (viewModel.service != null && viewModel.jobId != null) {
        viewModel.getOneServiceAllReview(viewModel.jobId!);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<SingleServiceViewModel>(
      builder: (context, viewModel, child) {
        final service = viewModel.service;

        if (service == null) {
          return Scaffold(
            appBar: AppBar(
              backgroundColor: Colors.transparent,
              elevation: 0,
              surfaceTintColor: Colors.transparent,
              title: Text(
                " Job Details",
                style: TextStyle(
                  color: const Color(0xff070707),
                  fontWeight: FontWeight.w600,
                  fontSize: 18.sp,
                ),
              ),
              centerTitle: true,
            ),
            body: const Center(child: CircularProgressIndicator()),
          );
        }

        final jobId = service.id ?? 'N/A';
        final price = service.price?.toString() ?? 'N/A';
        final location = service.address ?? 'N/A';
        final date = service.date ?? 'N/A';
        final description = service.description ?? 'No description available';
        final coverPhoto =
            service.lawnCoverPhoto != null
                ? '${ApiEndpoints.baseUrl}/uploads/images/${service.lawnCoverPhoto}'
                : 'assets/images/default_image.png';

        return Scaffold(
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
            surfaceTintColor: Colors.transparent,
            title: Text(
              "Job Details",
              style: TextStyle(
                color: const Color(0xff070707),
                fontWeight: FontWeight.w600,
                fontSize: 18.sp,
              ),
            ),
            centerTitle: true,
          ),
          body: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Column(
                children: [
                  // Image container
                  Container(
                    height: 206.h,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12.r),
                      image: DecorationImage(
                        image:
                            coverPhoto.startsWith('http')
                                ? NetworkImage(coverPhoto)
                                : AssetImage(coverPhoto) as ImageProvider,
                        fit: BoxFit.cover,
                        onError:
                            (exception, stackTrace) =>
                                const AssetImage('assets/images/no_image.png'),
                      ),
                    ),
                  ),
                  SizedBox(height: 18.h),
                  // Job ID and Price section
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Container(
                      //   padding: EdgeInsets.all(6.r),
                      //   decoration: BoxDecoration(
                      //     color: Colors.transparent,
                      //     borderRadius: BorderRadius.circular(50.r),
                      //     border: Border.all(
                      //       width: 1.4,
                      //       color: const Color(0xff6D964C),
                      //     ),
                      //   ),
                      //   // child: Text(
                      //   //   "Job ID: $jobId",
                      //   //   style: TextStyle(
                      //   //     color: const Color(0xff6D964C),
                      //   //     fontSize: 12.sp,
                      //   //     fontWeight: FontWeight.w400,
                      //   //   ),
                      //   // ),
                      // ),
                      Text(
                        "\$$price",
                        style: TextStyle(
                          color: const Color(0xff299C46),
                          fontSize: 24.sp,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 15.h),
                  // Location and Date section
                  Row(
                    children: [
                      Image.asset(
                        'assets/icons/location.png',
                        height: 24.h,
                        width: 24.w,
                      ),
                      SizedBox(width: 8.w),
                      Expanded(
                        child: Text(
                          location,
                          style: TextStyle(
                            color: const Color(0xff070707),
                            fontSize: 18.sp,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 9.h),
                  Row(
                    children: [
                      Image.asset(
                        'assets/icons/date.png',
                        height: 24.h,
                        width: 24.w,
                      ),
                      SizedBox(width: 8.w),
                      Text(
                        AppUtils.formattedDate(date),
                        style: TextStyle(
                          color: const Color(0xff777980),
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 12.h),
                  // Job description
                  Text(
                    description,
                    textAlign: TextAlign.left,
                    style: TextStyle(
                      color: const Color(0xff070707),
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  SizedBox(height: 20.h),
                  // Button and additional content
                  PrimaryOutlineButton(
                    text: "Edit Post",
                    onPressed: () {
                      Navigator.pushNamed(context, RouteNames.editPostScreen);
                    },
                  ),
                  //   SizedBox(height: 28.h),
                  //  const AboutLemur(),
                  SizedBox(height: 12.h),
                  const Divider(),
                  const ReviewWidget(),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
