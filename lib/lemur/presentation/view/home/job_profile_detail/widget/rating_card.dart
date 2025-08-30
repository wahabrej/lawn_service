import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class RatingCard extends StatelessWidget {
  const RatingCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 20),
        decoration: BoxDecoration(
          border: Border.all(color: Color(0xffE9E9EA)),
          borderRadius: BorderRadius.circular(8.r),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Column(
              children: [
                Row(
                  children: [
                    Image.asset(
                      "assets/icons/rating.png",
                      color: Color(0xff299C46),
                      height: 20,
                    ),
                    SizedBox(width: 6.w),

                    Text("4.9"),
                  ],
                ),
                Text(
                  "Rating",
                  style: TextStyle(
                    color: Color(0xff777980),
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
            SizedBox(width: 24),
            Container(height: 60, width: 2, color: Color(0xffE9E9EA)),
            SizedBox(width: 24),

            Column(
              children: [
                Row(
                  children: [
                    Image.asset(
                      "assets/icons/jobs.png",
                      color: Color(0xff299C46),
                      height: 20,
                    ),
                    SizedBox(width: 6.w),
                    Text("102"),
                  ],
                ),
                Text(
                  "Job Done",
                  style: TextStyle(
                    color: Color(0xff777980),
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
