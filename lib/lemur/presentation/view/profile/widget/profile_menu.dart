import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import '../../../viewmodels/profile/profile_viewmodel.dart';

class ProfileMenu extends StatelessWidget {
  const ProfileMenu({super.key});

  @override
  Widget build(BuildContext context) {
    final userInfo = context.watch<ProfileViewmodel>().userInfo;

    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: userInfo.length,
      itemBuilder: (context, index) {
        final item = userInfo[index];
        return Padding(
          padding: EdgeInsets.symmetric(vertical: 10.h),
          child: GestureDetector(
            onTap: () {
              if (item['route'] != null) {
                Navigator.pushNamed(context, item['route']);
              }
            },
            child: Container(
              padding: EdgeInsets.only(bottom: 10.h),
              decoration: const BoxDecoration(
                border: Border(
                  bottom: BorderSide(color: Color(0xffF8F8F8)),
                ),
              ),
              child: Row(
                children: [
                  Container(
                    padding: EdgeInsets.all(10.r),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(7.r),
                      color: Colors.grey[200],
                    ),
                    child: Image.asset(
                      item['image'],
                      height: 24.h,
                      width: 24.w,
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: Text(
                      item['title'],
                      style: TextStyle(
                        fontSize: 14.sp,
                        color: const Color(0xff070707),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  Icon(Icons.arrow_forward_ios, size: 16.w, color: Colors.grey),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
