import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:lawn_lemur/cors/constants/api_endpoints.dart';
import 'package:lawn_lemur/cors/utils/app_utils.dart';
import 'package:provider/provider.dart';
import '../../../../../cors/routes/route_names.dart';
import '../../../../../cors/theme/app_colors.dart';
import '../../../../domain/entities/active_post/active_post_entity.dart';
import '../../../viewmodels/single_service/single_service_viewmodel.dart';

class ActivePostCard extends StatelessWidget {
  final ServiceEntity job;

  const ActivePostCard({super.key, required this.job});

  @override
  Widget build(BuildContext context) {
    final jobId = job.id ?? '';
    return GestureDetector(
      onTap: () {
        Provider.of<SingleServiceViewModel>(context, listen: false).setJobId(jobId);
        Navigator.pushNamed(context, RouteNames.jobDetailsScreen);
      },
      child: Container(
        width: 280.w,
        margin: EdgeInsets.only(right: 12.w),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(color: AppColors.borderGray),
          color: AppColors.white,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(8.r),
                topRight: Radius.circular(8.r),
              ),
              child: Image.network(
                '${ApiEndpoints.baseUrl}/Uploads/images/${job.lawnCoverPhoto}' ??
                    'https://your-default-image-url.com/default-image.png',
                height: 200.h,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Image.asset(
                    'assets/images/no_image.png',
                    height: 200.h,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  );
                },
              ),
            ),
            Padding(
              padding: EdgeInsets.all(12.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Container(
                  //   padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
                  //   decoration: BoxDecoration(
                  //     border: Border.all(color: AppColors.textGreenSecondary, width: 1.5),
                  //     borderRadius: BorderRadius.circular(20.r),
                  //   ),
                  //   child: Text(
                  //     'ID: ${job.id ?? "N/A"}',
                  //     style: TextStyle(
                  //       fontSize: 13.sp,
                  //       color: AppColors.textGreenSecondary,
                  //       fontWeight: FontWeight.w500,
                  //     ),
                  //   ),
                  // ),
                 // SizedBox(height: 8.h),
                  Row(
                    children: [
                      SvgPicture.asset('assets/app_icons/svg/location.svg', height: 20.h, width: 20.w),
                      SizedBox(width: 4.w),
                      Expanded(
                        child: Text(
                          job.address ?? 'N/A',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 16.sp,
                            color: AppColors.textPrimary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 6.h),
                  Row(
                    children: [
                      SvgPicture.asset('assets/app_icons/svg/clock.svg', height: 16.h, width: 16.w),
                      SizedBox(width: 4.w),
                      Text(
                        AppUtils.formattedDate(job.date ?? 'N/A'),
                        style: TextStyle(fontSize: 12.sp, color: AppColors.textSecondary),
                      ),
                      SizedBox(width: 10.w),
                      //Icon(Icons.circle, size: 6.sp, color: AppColors.textSecondary),
                      SizedBox(width: 4.w),
                      Text(
                        '', // Placeholder for additional info if needed
                        style: TextStyle(fontSize: 12.sp, color: AppColors.textSecondary),
                      ),
                    ],
                  ),
                  SizedBox(height: 8.h),
                  Text(
                    job.description ?? 'No description available',
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontSize: 13.sp, color: AppColors.textSecondary),
                  ),
                ],
              ),
            ),
            const Spacer(),
            Padding(
              padding: EdgeInsets.only(left: 12.w, right: 12.w, bottom: 12.h),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '\$${job.price ?? 0}',
                    style: TextStyle(
                      fontSize: 22.sp,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.buttonColor,
                      padding: EdgeInsets.symmetric(horizontal: 40.w, vertical: 12.h),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.r)),
                    ),
                    onPressed: () {
                      Provider.of<SingleServiceViewModel>(context, listen: false).setJobId(jobId);
                      Navigator.pushNamed(context, RouteNames.jobDetailsScreen);
                    },
                    child: Text(
                      "View Details",
                      style: TextStyle(fontSize: 14.sp, color: AppColors.white),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}