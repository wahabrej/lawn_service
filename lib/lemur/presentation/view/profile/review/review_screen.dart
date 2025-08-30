import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lawn_lemur/cors/constants/api_endpoints.dart';
import 'package:lawn_lemur/cors/services/user_id_storage.dart';
import 'package:provider/provider.dart';
import '../../../viewmodels/profile/lemur_all_review_provider.dart';

class ReviewScreenLemure extends StatefulWidget {
  const ReviewScreenLemure({super.key});

  @override
  State<ReviewScreenLemure> createState() => _ReviewScreenState();
}

class _ReviewScreenState extends State<ReviewScreenLemure> {
  @override
  void initState() {
    super.initState();
    _loadUserIdAndFetchReviews();
  }

  Future<void> _loadUserIdAndFetchReviews() async {
    final _userIdStorage = UserIdStorage();
    final userId = await _userIdStorage.getUserId();
    debugPrint("The user Id is review screen: $userId");

    if (userId != null) {
      Provider.of<LemurAllReviewProvider>(
        context,
        listen: false,
      ).getAllReviewLemur(userId);
    } else {
      debugPrint("User ID is null");
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<LemurAllReviewProvider>(context);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: Text(
          'Reviews Screen',
          style: TextStyle(
            color: Color(0xff070707),
            fontWeight: FontWeight.w600,
            fontSize: 18.sp,
          ),
        ),
        centerTitle: true,
      ),
      body:
          provider.isLoading
              ? Center(child: CircularProgressIndicator())
              : provider.reviews.isEmpty
              ? Center(child: Text("No reviews yet"))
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
                            color: Colors.grey.withOpacity(0.1),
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
                                radius: 30,
                                backgroundImage: AssetImage(
                                  "${ApiEndpoints.baseUrl}/uploads/images/${review.userId?.avatar}",
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      review.userId?.name ?? "User",
                                      style: TextStyle(
                                        fontWeight: FontWeight.w500,
                                        fontSize: 16.sp,
                                      ),
                                    ),
                                    SizedBox(height: 4),
                                    Text(
                                      "Job ID: ${review.appointmentId ?? "N/A"}",
                                      style: TextStyle(
                                        fontSize: 12.sp,
                                        color: Colors.grey,
                                      ),
                                    ),
                                    Text(
                                      "Worker ID: ${review.workerId ?? "N/A"}",
                                      style: TextStyle(
                                        fontSize: 12.sp,
                                        color: Colors.grey,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Row(
                                children: [
                                  Icon(
                                    Icons.star,
                                    size: 20,
                                    color: Colors.amber,
                                  ),
                                  SizedBox(width: 4),
                                  Text(
                                    review.rating?.toStringAsFixed(1) ?? "0",
                                    style: TextStyle(
                                      fontWeight: FontWeight.w400,
                                      fontSize: 14.sp,
                                      color: Color(0xff070707),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          SizedBox(height: 12),
                          Text(
                            review.comment ?? "",
                            style: TextStyle(
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w400,
                              color: Color(0xff777980),
                            ),
                          ),
                          SizedBox(height: 12),
                          Row(
                            children: [
                              Icon(
                                Icons.calendar_month_rounded,
                                size: 18,
                                color: Colors.grey,
                              ),
                              SizedBox(width: 6),
                              Text(
                                review.createdAt?.split("T").first ?? "",
                                style: TextStyle(
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w400,
                                  color: Color(0xff777980),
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
