import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';
import '../../../../../cors/constants/api_endpoints.dart';
import '../../../../../cors/routes/route_names.dart';
import '../../../../../cors/theme/app_colors.dart';
import '../../../model/all_jobs_model.dart';
import '../../../viewmodels/home/home_viewmodel.dart';
import '../../../viewmodels/home/mour_review_provider.dart';

class ActivePostCard extends StatelessWidget {
  final Services service;

  const ActivePostCard({super.key, required this.service});

  String _truncateText(String? text, int wordLimit) {
    if (text == null || text.isEmpty) return 'No description available';
    final words = text.split(' ');
    return words.length <= wordLimit
        ? text
        : '${words.sublist(0, wordLimit).join(' ')}...';
  }

  String _formatDate(String? date) {
    if (date == null) return 'No date';
    try {
      final dateTime = DateTime.parse(date);
      return '${dateTime.day}/${dateTime.month}/${dateTime.year}';
    } catch (_) {
      return 'Invalid date';
    }
  }

  @override
  Widget build(BuildContext context) {
    final String jobId = service.sId ?? 'N/A';
    final homeProvider = Provider.of<HomeProviderLemur>(context, listen: false);
    final mowerReviewProvider = Provider.of<MourReviewProvider>(context, listen: false);


    return GestureDetector(
      onTap: () async{
        await mowerReviewProvider.getMowerDetail(service.userId);
        if (service.sId != null) {
          homeProvider.setJobId(jobId);
          Navigator.pushNamed(
            context,
            RouteNames.lemur_jobDetailsScreen,
            arguments: service,
          );
        }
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
            _buildImage(),
            Padding(
              padding: EdgeInsets.all(12.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 8.h),
                  _buildAddress(),
                  SizedBox(height: 6.h),
                  _buildDate(),
                  SizedBox(height: 8.h),
                  Text(
                    _truncateText(service.description, 12),
                    style: TextStyle(
                      fontSize: 13.sp,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            _BottomSection(service: service),
          ],
        ),
      ),
    );
  }

  Widget _buildImage() {
    final imageUrl =
        service.lawncoverphoto != null
            ? '${ApiEndpoints.baseUrl}/Uploads/images/${service.lawncoverphoto}'
            : 'https://via.placeholder.com/280x200';

    return ClipRRect(
      borderRadius: BorderRadius.vertical(top: Radius.circular(12.r)),
      child: Image.network(
        imageUrl,
        height: 200.h,
        width: double.infinity,
        fit: BoxFit.cover,
        errorBuilder:
            (_, __, ___) => Image.asset(
              'assets/images/no_image.png',
              height: 200.h,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
      ),
    );
  }

  Widget _buildAddress() {
    return Row(
      children: [
        SvgPicture.asset(
          'assets/app_icons/svg/location.svg',
          height: 20.h,
          width: 20.w,
        ),
        SizedBox(width: 4.w),
        Expanded(
          child: Text(
            service.address ?? 'No address',
            style: TextStyle(
              fontSize: 16.sp,
              color: AppColors.textPrimary,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDate() {
    return Row(
      children: [
        SvgPicture.asset(
          'assets/app_icons/svg/clock.svg',
          height: 16.h,
          width: 16.w,
        ),
        SizedBox(width: 4.w),
        Text(
          _formatDate(service.date),
          style: TextStyle(fontSize: 12.sp, color: AppColors.textSecondary),
        ),
      ],
    );
  }
}

class _BottomSection extends StatelessWidget {
  final Services service;

  const _BottomSection({required this.service});

  @override
  Widget build(BuildContext context) {
    return Consumer<HomeProviderLemur>(
      builder: (context, homeProvider, _) {
        final String? id = service.sId;
        final bool alreadyApplied =
            id == null ? false : homeProvider.hasApplied(id);
        final bool isLoading =
            id == null ? false : homeProvider.isJobRequestLoading(id);

        final bool disabled = id == null || alreadyApplied || isLoading;

        // Listen for error or success messages
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (homeProvider.errorMessage != null &&
              homeProvider.lastResponseStatus == 409) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(homeProvider.errorMessage!),
                duration: const Duration(seconds: 3),
              ),
            );
            homeProvider
                .clearSuccessMessage(); // Clear to avoid repeated messages
          } else if (homeProvider.successMessage != null) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(homeProvider.successMessage!),
                duration: const Duration(seconds: 3),
              ),
            );
            homeProvider.clearSuccessMessage();
          }
        });

        return Padding(
          padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  '\$${service.price?.toStringAsFixed(0) ?? '0'}',
                  style: TextStyle(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
              SizedBox(
                height: 44.h,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor:
                        disabled ? AppColors.borderGray : AppColors.buttonColor,
                    padding: EdgeInsets.symmetric(
                      horizontal: 24.w,
                      vertical: 12.h,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                  ),
                  onPressed:
                      disabled
                          ? null
                          : () async {
                            await homeProvider.requestJob(id);
                          },
                  child: Text(
                    alreadyApplied
                        ? "Applied"
                        : (isLoading ? "Please wait..." : "Request to Mow"),
                    style: TextStyle(
                      fontSize: 16.sp,
                      color: AppColors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
