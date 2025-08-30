import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../../../../cors/constants/api_endpoints.dart';
import '../../../viewmodels/home/mour_review_provider.dart';

class MourReview extends StatefulWidget {
  const MourReview({super.key});

  @override
  State<MourReview> createState() => _MourReviewState();
}

class _MourReviewState extends State<MourReview> {
  @override
  void initState() {
    super.initState();

    // Safely read route args after first frame, then fetch
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final args = ModalRoute.of(context)?.settings.arguments;
      final mourId = (args is Map<String, dynamic>) ? args['mourId'] as String? : null;

      if (mourId == null || mourId.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Missing mourId for reviews')),
        );
        return;
      }

      context.read<MourReviewProvider>().getMourReview(mourId);
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<MourReviewProvider>();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        centerTitle: true,
        title: Text(
          'Reviews Screen',
          style: TextStyle(
            color: const Color(0xff070707),
            fontWeight: FontWeight.w600,
            fontSize: 18.sp,
          ),
        ),
      ),
      body: provider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : provider.reviews.isEmpty
          ? const Center(child: Text("No reviews yet"))
          : ListView.builder(
        itemCount: provider.reviews.length,
        padding: const EdgeInsets.all(16),
        itemBuilder: (context, index) {
          final review = provider.reviews[index];
          final avatarUrl = review.workerId?.avatar != null && review.workerId!.avatar!.isNotEmpty
              ? "${ApiEndpoints.baseUrl}/uploads/images/${review.workerId!.avatar}"
              : 'https://via.placeholder.com/150';

          return Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(color: Colors.grey.shade200),
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.06),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CircleAvatar(
                        radius: 24.r,
                        backgroundImage: NetworkImage(avatarUrl),
                        backgroundColor: Colors.grey[200],
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(review.workerId?.name ?? "N/A",
                                style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w600)),
                            Text(
                              "User Id: ${review.userId ?? "User"}",
                              style: TextStyle(fontSize: 12.sp, color: Colors.grey),
                            ),
                            SizedBox(height: 4.h),
                            Text(
                              "Job ID: ${review.appointmentId ?? "N/A"}",
                              style: TextStyle(fontSize: 12.sp, color: Colors.grey),
                            ),
                          ],
                        ),
                      ),
                      Row(
                        children: [
                          const Icon(Icons.star, size: 18, color: Colors.amber),
                          SizedBox(width: 4.w),
                          Text(
                            (review.rating ?? 0).toStringAsFixed(1),
                            style: TextStyle(
                              fontWeight: FontWeight.w500,
                              fontSize: 14.sp,
                              color: const Color(0xff070707),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(height: 12.h),
                  Text(
                    review.comment ?? "",
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w400,
                      color: const Color(0xff777980),
                    ),
                  ),
                  SizedBox(height: 12.h),
                  Row(
                    children: [
                      const Icon(Icons.calendar_month_rounded, size: 18, color: Colors.grey),
                      SizedBox(width: 6.w),
                      Text(
                        (review.createdAt ?? '').split("T").first,
                        style: TextStyle(
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w400,
                          color: const Color(0xff777980),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
