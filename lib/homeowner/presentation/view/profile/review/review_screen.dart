import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lawn_lemur/cors/services/user_id_storage.dart';
import 'package:lawn_lemur/homeowner/presentation/viewmodels/profile/mower_all_review_list_provider.dart';
import 'package:provider/provider.dart';

import '../../../../../cors/constants/api_endpoints.dart';

class ReviewScreen extends StatefulWidget {
  const ReviewScreen({super.key});

  @override
  State<ReviewScreen> createState() => _ReviewScreenState();
}

class _ReviewScreenState extends State<ReviewScreen> {
  @override
  void initState() {
    super.initState();
    _loadUserIdAndFetchReviews();
  }

  Future<void> _loadUserIdAndFetchReviews() async {
    final userIdStorage = UserIdStorage();
    final userId = await userIdStorage.getUserId();
    debugPrint("The user Id in review screen: $userId");

    if (userId != null) {
      Provider.of<MowerAllReviewListProvider>(
        context,
        listen: false,
      ).getAllReviewLemur(userId);
    } else {
      debugPrint("User ID is null");
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<MowerAllReviewListProvider>(context);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: Text(
          'Reviews Screen',
          style: TextStyle(
            color: const Color(0xff070707),
            fontWeight: FontWeight.w600,
            fontSize: 18.sp,
          ),
        ),
        centerTitle: true,
      ),
      body:
          provider.isLoading
              ? const Center(child: CircularProgressIndicator())
              : provider.reviews.isEmpty
              ? const Center(child: Text("No reviews yet"))
              : ListView.builder(
                itemCount: provider.reviews.length,
                padding: const EdgeInsets.all(16),
                itemBuilder: (context, index) {
                  final review = provider.reviews[index];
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
                            color: Colors.grey,
                            blurRadius: 5,
                            offset: const Offset(0, 2),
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
                                backgroundImage: NetworkImage(
                                  review.workerId?.avatar != null
                                      ? "${ApiEndpoints.baseUrl}/uploads/images/${review.workerId?.avatar}"
                                      : 'https://via.placeholder.com/150',
                                ),
                                backgroundColor: Colors.grey[200],
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(review.workerId?.name ?? "N/A"),
                                    Text(
                                      "User Id: ${review.userId ?? "User"}",
                                      style: TextStyle(
                                        fontSize: 14.sp,
                                        color: Colors.grey,
                                      ),
                                    ),
                                    SizedBox(height: 4.h),
                                    Text(
                                      "Job ID: ${review.appointmentId ?? "N/A"}",
                                      style: TextStyle(
                                        fontSize: 14.sp,
                                        color: Colors.grey,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Row(
                                children: [
                                  const Icon(
                                    Icons.star,
                                    size: 20,
                                    color: Colors.amber,
                                  ),
                                  SizedBox(width: 4.w),
                                  Text(
                                    review.rating?.toStringAsFixed(1) ?? "0",
                                    style: TextStyle(
                                      fontWeight: FontWeight.w400,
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
                              const Icon(
                                Icons.calendar_month_rounded,
                                size: 18,
                                color: Colors.grey,
                              ),
                              SizedBox(width: 6.w),
                              Text(
                                review.createdAt?.split("T").first ?? "",
                                style: TextStyle(
                                  fontSize: 14.sp,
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
