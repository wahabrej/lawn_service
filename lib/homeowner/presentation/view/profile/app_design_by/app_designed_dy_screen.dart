import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:lawn_lemur/homeowner/presentation/view/widgets/custom_app_bar.dart';

import '../../../../../cors/theme/app_colors.dart';

class AppDesignedByScreen extends StatelessWidget {
  const AppDesignedByScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,

      appBar: CustomAppBar(title: "Designed & Developed by", showBackButton: true),

      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Icon and Title Section
            Center(
              child: Container(
                padding: EdgeInsets.all(20.w),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      padding: EdgeInsets.all(12.w),
                      decoration: BoxDecoration(

                        color: Color(0xFFE4EDDA),
                        shape: BoxShape.circle,
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: Image.asset(
                          "assets/icons/rocket.png",
                          color: AppColors.buttonColor,
                          scale: 1.9,
                        ),

                      ),
                    ),
                    SizedBox(height: 16.h),
                    Text(
                      "Designed & Developed by",
                      style: TextStyle(
                        fontSize: 14.sp,
                        color: AppColors.textPrimary,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    SizedBox(height: 8.h),
                    Text(
                      "Backbencher Studio",
                      style: TextStyle(
                        fontSize: 24.sp,
                        fontWeight: FontWeight.w600,
                        color: AppColors.buttonColor,
                      ),
                    ),
                    SizedBox(height: 8.h),
                    Text(
                      "Empowering Your Ideas",
                      style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w400,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            SizedBox(height: 24.h),

            // Team Members Section
            Expanded(
              child: ListView.separated(
                itemCount: 4,
                separatorBuilder: (context, index) => SizedBox(height: 16.h), // Add margin between items
                itemBuilder: (context, index) {
                  final teamMembers = [
                    {
                      'name': "Samira Sattar Simin",
                      'role': "Lead Ui/UX Designer",
                      'detail': "Samira is the creative mastermind behind our designs.",
                    },
                    {
                      'name': "Afsana Alom Tisha",
                      'role': "Junior Ui/UX Designer",
                      'detail': "Afsana brings innovative ideas to our design team.",
                    },
                    {
                      'name': "Mohammad Wahab Reja",
                      'role': "Mobile App Developer",
                      'detail': "Wahab develops seamless mobile app experiences.",
                    },
                    {
                      'name': "Md Shahriar Asif Rezan",
                      'role': "Mobile App Developer",
                      'detail': "Rezan is an expert in optimizing mobile app performance.",
                    },
                  ];
                  return _buildTeamMember(
                    context,
                    teamMembers[index]['name']!,
                    teamMembers[index]['role']!,
                    teamMembers[index]['detail']!,
                  );
                },
              ),
            ),

            // URL at the bottom with onClick, blue color, and underline
            Padding(
              padding: EdgeInsets.only(top: 16.h, bottom: 16.h),
              child: GestureDetector(
                onTap: () {
                  // Placeholder action: Show a SnackBar when the URL is tapped
                  // ScaffoldMessenger.of(context).showSnackBar(
                  //   SnackBar(content: Text('URL tapped: www.backbencher.studio')),
                  // );
                },
                child: Text(
                  "www.backbencher.studio",
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: Colors.blue, // Set text color to blue
                    fontWeight: FontWeight.w400,
                    decoration: TextDecoration.underline, // Add underline
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Team Member List Item Widget with Info Icon
  Widget _buildTeamMember(BuildContext context, String name, String role, String detailInfo) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.h),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center, // Center the name and role vertically
        children: [
          // Row with name and info icon beside it
          Row(
            mainAxisAlignment: MainAxisAlignment.center, // Center the row
            children: [
              // Display the name
              Text(
                name,
                style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w500,
                  color: AppColors.textPrimary,
                ),
              ),
              SizedBox(width: 4.w),
              // Display the info icon beside the name with no padding
              GestureDetector(
                onTap: () {
                  _showDetailDialog(context, name, role, detailInfo);
                },
                child: Icon(
                  Icons.info_outline,
                  color: Colors.grey,
                ),
              ),
            ],
          ),
          SizedBox(height: 4.h),
          // Row to add SizedBox on the right of the role text
          Row(
            mainAxisAlignment: MainAxisAlignment.center, // Center the row
            children: [
              Expanded(
                child: Text(
                  role,
                  textAlign: TextAlign.center, // Center the role text
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: AppColors.textSecondary,
                  ),
                ),
              ),
              SizedBox(width: 10.w), // Add 10.w space on the right
            ],
          ),
        ],
      ),
    );
  }

  // Function to show a detail dialog with information about the team member
  void _showDetailDialog(BuildContext context, String name, String role, String detailInfo) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: AppColors.white, // Set dialog background to white
          title: Text(name),
          content: Text(
            "$role\n\n$detailInfo",
            style: TextStyle(
              fontSize: 16.sp,
              color: AppColors.textPrimary,
            ),
          ),
          actions: <Widget>[
            TextButton(
              child: Text("Close"),
              style: TextButton.styleFrom(
               textStyle: TextStyle(
                 fontSize: 16.sp,
                  color: AppColors.textPrimary,
               )
              ),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }
}