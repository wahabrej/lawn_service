import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lawn_lemur/cors/routes/route_names.dart';
import 'package:provider/provider.dart';
import '../../../../../cors/constants/api_endpoints.dart';
import '../../../viewmodels/home/mour_review_provider.dart';
import '../job_profile_detail/widget/about_lemur.dart';
import '../job_profile_detail/widget/review_widget.dart';
import '../../../model/all_jobs_model.dart';

class JobDetailsScreen extends StatelessWidget {
  const JobDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final Services service =
        ModalRoute.of(context)!.settings.arguments as Services;
    final provider = Provider.of<MourReviewProvider>(context);
    final mowerName = provider.mowerDetailModel?.data?.name;
    final mowerLocation = provider.mowerDetailModel?.data?.address;
    final mowerAvatar = provider.mowerDetailModel?.data?.avatar;
    final mowerRating = provider.mowerDetailModel?.data?.rating;
    debugPrint(
      "The url is ${ApiEndpoints.baseUrl}/uploads/images/${mowerAvatar}",
    );

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        title: Text(
          "Job Details ",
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
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildImage(service),
              SizedBox(height: 18.h),
              _buildJobIdAndPrice(service),
              SizedBox(height: 15.h),
              _buildLocationAndDate(service),
              SizedBox(height: 12.h),
              Text(
                service.description ?? 'No description available',
                style: TextStyle(
                  fontSize: 14.sp,
                  color: const Color(0xff777980),
                ),
              ),
              SizedBox(height: 28.h),
              Align(
                alignment: Alignment.center,

                child: Text(
                  "Homeowner",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),

              GestureDetector(
                onTap: () {
                  final mourId = service.userId ?? '';
                  if (mourId.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('No mower/user id found for reviews'),
                      ),
                    );
                    return;
                  }

                  // Go to review page with args
                  Navigator.pushNamed(
                    context,
                    RouteNames.mourReview,
                    arguments: {'mourId': mourId},
                  );

                  debugPrint("The sId Id in review screen: ${service.sId}");
                  debugPrint(
                    "The userId Id in review screen: ${service.userId}",
                  );
                  debugPrint("The iV Id in review screen: ${service.iV}");
                },
                child: Container(
                  padding: const EdgeInsets.all(20),
                  width: MediaQuery.of(context).size.width * 0.9,
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey),
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      CircleAvatar(
                        radius: 45.r,
                        backgroundImage: NetworkImage(
                          mowerAvatar != null
                              ? "${ApiEndpoints.baseUrl}/uploads/images/${mowerAvatar}"
                              : 'https://via.placeholder.com/150',
                        ),
                        backgroundColor: Colors.grey[200],
                      ),
                      SizedBox(height: 10),

                      Text(mowerName ?? "N/A"),
                      Text(mowerLocation ?? "N/A"),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.star, color: Colors.amber),
                          SizedBox(width: 5.w),
                          Text(
                            "( ${mowerRating != null ? mowerRating.toString() : "N/A"} )",
                            style: TextStyle(
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w500,
                              color: Colors.black,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildImage(Services service) {
    final imageUrl =
        service.lawncoverphoto != null
            ? '${ApiEndpoints.baseUrl}/uploads/images/${service.lawncoverphoto}'
            : 'assets/images/field_1.png';

    return Container(
      height: 206.h,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12.r),
        image: DecorationImage(
          image:
              service.lawncoverphoto != null
                  ? NetworkImage(imageUrl)
                  : const AssetImage('assets/images/field_1.png')
                      as ImageProvider,
          fit: BoxFit.cover,
        ),
      ),
    );
  }

  Widget _buildJobIdAndPrice(Services service) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Container(
          padding: EdgeInsets.all(6.r),
          decoration: BoxDecoration(
            color: Colors.transparent,
            borderRadius: BorderRadius.circular(50.r),
            border: Border.all(width: 1.4, color: const Color(0xff6D964C)),
          ),
          child: Text(
            "Job ID: ${service.sId ?? 'N/A'}",
            style: TextStyle(
              color: const Color(0xff6D964C),
              fontSize: 12.sp,
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
        Text(
          "\$${service.price?.toStringAsFixed(0) ?? '0'}",
          style: TextStyle(
            color: const Color(0xff299C46),
            fontSize: 24.sp,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  Widget _buildLocationAndDate(Services service) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Image.asset('assets/icons/location.png', height: 24.h, width: 24.w),
            SizedBox(width: 8.w),
            Expanded(
              child: Text(
                service.address ?? 'No address',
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
            Image.asset('assets/icons/date.png', height: 24.h, width: 24.w),
            SizedBox(width: 8.w),
            Text(
              _formatDate(service.date),
              style: TextStyle(
                color: const Color(0xff777980),
                fontSize: 14.sp,
                fontWeight: FontWeight.w400,
              ),
            ),
            SizedBox(width: 4.w),
            ClipOval(
              child: Container(
                height: 7,
                width: 7,
                color: const Color(0xff777980),
              ),
            ),
            SizedBox(width: 4.w),
            Text(
              _formatTime(service.date),
              style: TextStyle(
                color: const Color(0xff777980),
                fontSize: 14.sp,
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ),
      ],
    );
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

  String _formatTime(String? date) {
    if (date == null) return 'No time';
    try {
      final dateTime = DateTime.parse(date);
      return '${dateTime.hour}:${dateTime.minute.toString().padLeft(2, '0')} ${dateTime.hour >= 12 ? 'PM' : 'AM'}';
    } catch (_) {
      return 'Invalid time';
    }
  }
}
