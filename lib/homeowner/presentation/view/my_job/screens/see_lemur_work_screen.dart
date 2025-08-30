import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import '../../../../../cors/constants/api_endpoints.dart';
import '../../../../../cors/routes/route_names.dart';
import '../../../../../cors/theme/app_colors.dart';
import '../../../../../homeowner/presentation/viewmodels/my_job/progress_job_viewmodel.dart';

class SeeLemurWorkScreen extends StatelessWidget {
  const SeeLemurWorkScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final progressJobProvider = Provider.of<ProgressJobProvider>(context);

    // Get image URLs from provider
    final beforeImageUrl = progressJobProvider.beforeImageUrl ?? '';
    final afterImageUrl = progressJobProvider.afterImageUrl ?? '';
    final jobId = progressJobProvider.jobId;

    String stageLabel = 'Job photo';

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 24.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                'See Lemur Work',
                style: TextStyle(
                  fontSize: 24.sp,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 12.h),
              Text(
                'Lemur has finished your lawn mowing job.\nYou can now review his work.',
                style: TextStyle(
                  fontSize: 16.sp,
                  color: AppColors.textGraySecondary,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 24.h),
              ClipRRect(
                borderRadius: BorderRadius.circular(12.r),
                child: Image.network(
                  beforeImageUrl,
                  width: double.infinity,
                  height: 160.h,
                  fit: BoxFit.cover,
                  errorBuilder:
                      (context, error, stackTrace) => Container(
                    height: 160.h,
                    color: Colors.grey[300],
                    child: const Center(child: Text('Image not available')),
                  ),
                ),
              ),
              SizedBox(height: 8.h),
              Text(
                stageLabel,
                style: TextStyle(
                  fontSize: 18.sp,
                  color: AppColors.textSecondary,
                ),
              ),
              SizedBox(height: 24.h),
              ClipRRect(
                borderRadius: BorderRadius.circular(12.r),
                child: Image.network(
                  afterImageUrl,
                  width: double.infinity,
                  height: 160.h,
                  fit: BoxFit.cover,
                  errorBuilder:
                      (context, error, stackTrace) => Container(
                    height: 160.h,
                    color: Colors.grey[300],
                    child: const Center(child: Text('Image not available')),
                  ),
                ),
              ),
              SizedBox(height: 8.h),
              Text(
                'After lawn photo',
                style: TextStyle(
                  fontSize: 18.sp,
                  color: AppColors.textSecondary,
                ),
              ),
              SizedBox(height: 24.h),
              Text(
                'Confirm if the work is completed. If not then you\ncan report issue or ask for refund.',
                style: TextStyle(
                  fontSize: 14.sp,
                  color: AppColors.textGraySecondary,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 24.h),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {
                        Navigator.pushNamed(
                          context,
                          RouteNames.refundScreen,
                        );
                      },
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: Colors.red),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8.r),
                        ),
                        padding: EdgeInsets.symmetric(vertical: 12.h),
                      ),
                      child: Text(
                        'Request Refund',
                        style: TextStyle(color: Colors.red, fontSize: 14.sp),
                      ),
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        if (jobId == null) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Error: Job ID is missing')),
                          );
                          return;
                        }

                        progressJobProvider
                            .homeOwnerJobCompleteAccept(jobId)
                            .then((_) {
                          Navigator.pushNamed(
                            context,
                            RouteNames.jobCompleteOldLemurScreen,
                          );
                        }).catchError((error) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('Error: $error')),
                          );
                        });
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.buttonColorBlue,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8.r),
                        ),
                        padding: EdgeInsets.symmetric(vertical: 12.h),
                      ),
                      child: Text(
                        'Job Done Owner',
                        style: TextStyle(
                          fontSize: 14.sp,
                          color: AppColors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}