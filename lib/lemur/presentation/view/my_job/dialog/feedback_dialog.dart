import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:provider/provider.dart';
import '../../../../../cors/routes/route_names.dart';
import '../../../../../cors/theme/app_colors.dart';
import '../../../viewmodels/my_job/confirm_schedule_job/confirm_schedule_jobs_provider.dart';

class FeedbackDialogLemur extends StatefulWidget {
  final void Function(double rating, String feedback)? onSubmit;
  final String appointmentId; // ✅ Required appointmentId passed from parent

  const FeedbackDialogLemur({
    this.onSubmit,
    required this.appointmentId,
    Key? key,
  }) : super(key: key);

  @override
  State<FeedbackDialogLemur> createState() => _FeedbackDialogState();
}

class _FeedbackDialogState extends State<FeedbackDialogLemur> {
  double _rating = 0;
  final TextEditingController _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final confirmScheduleJobsProvider =
    Provider.of<ConfirmScheduleJobsProvider>(context);

    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
      backgroundColor: AppColors.background,
      child: Padding(
        padding: EdgeInsets.all(20.r),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Align(
              alignment: Alignment.topRight,
              child: GestureDetector(
                onTap: () => Navigator.of(context).pop(),
                child: Icon(Icons.close, size: 24.sp, color: AppColors.textGray),
              ),
            ),
            SizedBox(height: 10.h),
            Text(
              'Give us your feedback',
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 10.h),
            Text(
              'What is your experience while using\nour services?',
              style: TextStyle(
                fontSize: 15.sp,
                color: AppColors.textSecondary,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 16.h),
            RatingBar.builder(
              initialRating: _rating,
              minRating: 1,
              allowHalfRating: true,
              itemCount: 5,
              itemSize: 36.sp,
              unratedColor: AppColors.borderGray,
              itemPadding: EdgeInsets.symmetric(horizontal: 4.w),
              itemBuilder: (context, _) => Icon(Icons.star, color: Colors.amber),
              onRatingUpdate: (rating) {
                setState(() => _rating = rating);
              },
            ),
            SizedBox(height: 30.h),
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Write your feedback (optional)',
                style: TextStyle(
                  fontSize: 15.sp,
                  fontWeight: FontWeight.w500,
                  color: AppColors.textGray,
                ),
              ),
            ),
            SizedBox(height: 6.h),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 12.w),
              decoration: BoxDecoration(
                color: AppColors.cardBackground,
                borderRadius: BorderRadius.circular(8.r),
              ),
              child: TextField(
                controller: _controller,
                maxLines: 4,
                style: TextStyle(fontSize: 14.sp, color: AppColors.textPrimary),
                decoration: InputDecoration(
                  border: InputBorder.none,
                  hintText: 'Please write here',
                  hintStyle: TextStyle(color: AppColors.textGraySecondary),
                ),
              ),
            ),
            SizedBox(height: 20.h),
            SizedBox(
              width: double.infinity,
              height: 44.h,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.buttonColorBlue,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                ),
                onPressed: () {


                  debugPrint("THe appointmnert id for the review is ${widget.appointmentId}");
                  confirmScheduleJobsProvider.lemur_give_review(
                    appointmentIdlemur: widget.appointmentId,
                    rating: _rating,
                    reviewText: _controller.text.trim(),
                  );

                  widget.onSubmit?.call(_rating, _controller.text.trim());

                  Navigator.pushNamed(context, RouteNames.lemur_parentScreens);
                },
                child: Text(
                  'Submit',
                  style: TextStyle(fontSize: 14.sp, color: AppColors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
