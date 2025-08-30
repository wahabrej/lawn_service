import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class InviteFriendScreen extends StatelessWidget {
  const InviteFriendScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: Text(
          'Invite Friends',
          style: TextStyle(
            color: Color(0xff070707),
            fontWeight: FontWeight.w600,
            fontSize: 18.sp,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // 🎯 Header Image
            Image.asset(
              'assets/app_icons/onboarding_3.png',
              height: 220.h,
              fit: BoxFit.contain,
            ),

            SizedBox(height: 15.h),

            // 🎯 Heading
            Text(
              "Invite Friends & Earn Rewards",
              style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.w600),
              textAlign: TextAlign.center,
            ),

            SizedBox(height: 4.h),

            // 🎯 Subheading
            Text(
              "Share Lawn Lemur and get lawn care for Free",
              style: TextStyle(
                fontWeight: FontWeight.w400,
                fontSize: 14.sp,
                color: Colors.grey,
              ),
              textAlign: TextAlign.center,
            ),

            SizedBox(height: 23.h),

            // 🎯 Invite Button
            SizedBox(
              width: MediaQuery.of(context).size.width * 0.9,
              child: ElevatedButton(
                onPressed: () {
                  // TODO: Add referral logic
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1877F2),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  padding: EdgeInsets.symmetric(
                    horizontal: 24.w,
                    vertical: 14.h,
                  ),
                ),
                child: const Text(
                  "Invite Friends",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: Colors.white,
                  ),
                ),
              ),
            ),

            SizedBox(height: 28.h),

            // 🎯 Referral Program Card with Progress Bar (only if progress is passed)
            _InfoCard(
              iconPath: 'assets/images/refer.png',
              title: 'Referral Program',
              bgColor: const Color(0xffF3F7EE),
              borderColor: const Color(0xff2A9C46),
              message:
                  "If 3 friends install and sign up with your referral link, your next lawn job is 100% free. The platform covers the cost!",
              progress: 0.33, // Example progress (can be dynamically passed)
            ),

            SizedBox(height: 16.h),

            // 🎯 First Job Discount Card
            _InfoCard(
              iconPath: 'assets/images/discount.png',
              title: 'First Job Discount',
              bgColor: const Color(0xffFFFAEB),
              borderColor: const Color(0xffF7B128),
              message:
                  "Get discounts when friends join with your referral code! They save, you earn credits.",
            ),

            SizedBox(height: 24.h),

            // 🎯 How it Works Title
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "How it works",
                style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w600),
              ),
            ),

            SizedBox(height: 12.h),

            // 🎯 How it Works Steps
            _BulletRow(
              bold: "Your friend ",
              normal: "gets \$5 off their first lawn job",
            ),
            SizedBox(height: 8.h),
            _BulletRow(
              bold: "You ",
              normal: "get \$5 credit after they complete it",
            ),

            SizedBox(height: 24.h),
          ],
        ),
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  final String iconPath;
  final String title;
  final String message;
  final Color bgColor;
  final Color borderColor;
  final double? progress; // Progress is now optional

  const _InfoCard({
    required this.iconPath,
    required this.title,
    required this.message,
    required this.bgColor,
    required this.borderColor,
    this.progress, // Progress can be passed or omitted
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: bgColor,
        border: Border(left: BorderSide(color: borderColor, width: 3.0)),
        borderRadius: BorderRadius.all(
          Radius.circular(12.r),

        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Icon and title
          Row(
            children: [
              Image.asset(iconPath, height: 32.h, width: 32.w),
              SizedBox(width: 10.w),
              Text(
                title,
                style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xff000000),
                ),
              ),
            ],
          ),
          SizedBox(height: 12.h),
          Text(
            message,
            style: TextStyle(
              fontSize: 14.sp,
              height: 1.5,
              color: const Color(0xff4A4C56),
            ),
          ),
          SizedBox(height: 16.h),

          // Show Progress Bar only if progress is provided
          if (progress != null)
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  height: 15.0,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20.0),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(20.0),
                    child: LinearProgressIndicator(
                      value: progress,
                      backgroundColor: Colors.grey[300],
                      valueColor: AlwaysStoppedAnimation<Color>(borderColor),
                    ),
                  ),
                ),
                SizedBox(height: 8.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(
                      "Yay! ${3 - (progress! * 3).round()} more to go.",
                      // Dynamic text based on progress
                      style: TextStyle(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w500,
                        color: borderColor,
                      ),
                    ),
                  ],
                ),
              ],
            )
        ],
      ),
    );
  }
}

class _BulletRow extends StatelessWidget {
  final String bold;
  final String normal;

  const _BulletRow({required this.bold, required this.normal});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Bullet dot
        Container(
          margin: EdgeInsets.only(top: 6.h, right: 8.w),
          height: 6.h,
          width: 6.w,
          decoration: const BoxDecoration(
            color: Colors.black,
            shape: BoxShape.circle,
          ),
        ),

        // RichText content
        Expanded(
          child: RichText(
            text: TextSpan(
              children: [
                TextSpan(
                  text: bold,
                  style: TextStyle(
                    color: const Color(0xff070707),
                    fontWeight: FontWeight.w600,
                    fontSize: 14.sp,
                  ),
                ),
                TextSpan(
                  text: normal,
                  style: TextStyle(
                    color: const Color(0xff4A4C56),
                    fontWeight: FontWeight.w400,
                    fontSize: 14.sp,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
