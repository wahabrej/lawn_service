import 'package:flutter/material.dart';
import 'package:flutter_rating/flutter_rating.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import '../../../../../../cors/constants/api_endpoints.dart';
import '../../../../viewmodels/single_service/single_service_viewmodel.dart';

class ReviewWidget extends StatelessWidget {
  const ReviewWidget({super.key});

  @override
  Widget build(BuildContext context) {
    // Trigger review fetch after the first frame
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final viewModel = Provider.of<SingleServiceViewModel>(
        context,
        listen: false,
      );
      if (viewModel.reviews == null && !viewModel.isLoadingReviews) {
        viewModel.getOneServiceAllReview(viewModel.jobId!);
      }
    });

    return Consumer<SingleServiceViewModel>(
      builder: (context, viewModel, child) {
        if (viewModel.isLoadingReviews) {
          return const Center(child: CircularProgressIndicator());
        }

        final reviews = viewModel.reviews?.reviews;

        if (reviews == null || reviews.isEmpty) {
          return Center(
            child: Text(
              "No reviews available",
              style: TextStyle(fontSize: 16.sp, color: const Color(0xff777980)),
            ),
          );
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Reviews (${viewModel.reviews?.totalReview ?? 0})",
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.w600,
                color: const Color(0xff070707),
              ),
            ),
            SizedBox(height: 12.h),
            ListView.builder(
              itemCount: reviews.length,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemBuilder: (context, index) {
                final review = reviews[index];
                return Padding(
                  padding: EdgeInsets.only(bottom: 20.h),
                  child: Container(
                    padding: EdgeInsets.all(12.w),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12.r),
                      boxShadow: const [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 4,
                          offset: Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Top row: avatar + name + rating
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CircleAvatar(
                              radius: 24.r,
                              backgroundImage: NetworkImage(
                                review.workerId?.avatar != null
                                    ? "${ApiEndpoints.baseUrl}/uploads/images/${review.workerId?.avatar}"
                                    : 'https://via.placeholder.com/150',
                              ),
                              backgroundColor: Colors.grey[200],
                            ),
                            SizedBox(width: 12.w),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    review.userId ?? "Anonymous",
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16.sp,
                                    ),
                                  ),
                                  SizedBox(height: 4.h),
                                  Row(
                                    children: [
                                      StarRating(
                                        rating: (review.rating ?? 0).toDouble(),
                                        size: 16.w,
                                        starCount: 5,
                                        color: Colors.amber,
                                        borderColor: Colors.grey,
                                        allowHalfRating: true,
                                        onRatingChanged: null,
                                      ),
                                      SizedBox(width: 6.w),
                                      Text(
                                        "${review.rating ?? 0}",
                                        style: TextStyle(
                                          fontWeight: FontWeight.w600,
                                          fontSize: 14.sp,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 12.h),
                        // Review Text
                        Text(
                          review.comment ?? "No comment provided",
                          style: TextStyle(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w400,
                            color: const Color(0xff777980),
                            height: 1.5,
                          ),
                        ),
                        SizedBox(height: 8.h),
                        // Review Date
                        Text(
                          review.createdAt != null
                              ? _formatDate(review.createdAt!)
                              : "Unknown date",
                          style: TextStyle(
                            fontSize: 12.sp,
                            color: const Color(0xff777980),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ],
        );
      },
    );
  }

  String _formatDate(String date) {
    try {
      final dateTime = DateTime.parse(date);
      return "${dateTime.day}/${dateTime.month}/${dateTime.year}";
    } catch (e) {
      return date;
    }
  }
}
