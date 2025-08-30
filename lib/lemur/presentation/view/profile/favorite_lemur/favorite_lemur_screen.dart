import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class FavoriteLemurScreen extends StatelessWidget {
  const FavoriteLemurScreen({super.key});

  @override
  Widget build(BuildContext context) {
    List<Map<String, dynamic>> favoriteLemurs = [
      {
        'image': "assets/images/jcob.png",
        'name': "Jacob W.",
        'location': "Long Beach, CA",
        'rating': 3.4,
      },
      {
        'image': "assets/images/wahab.png",
        'name': "Wahab K.",
        'location': "Long Beach, CA",
        'rating': 4.2,
      },
      {
        'image': "assets/images/kurt.png",
        'name': "Kurt Bates",
        'location': "Long Beach, CA",
        'rating': 4.7,
      },
      {
        'image': "assets/images/jcob.png",
        'name': "Jacob W.",
        'location': "Long Beach, CA",
        'rating': 3.4,
      },
      {
        'image': "assets/images/wahab.png",
        'name': "Wahab K.",
        'location': "Long Beach, CA",
        'rating': 4.2,
      },
    ];

    return Scaffold(
      appBar: AppBar(


          backgroundColor: Colors.transparent,
          title:  Text('Favorite Lemurs',style: TextStyle(
            color: Color(0xff070707),
            fontWeight: FontWeight.w600,
            fontSize: 18.sp
          ),), centerTitle: true),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: 20.h),
            Text(
              "List of favorite Lemurs",
              style: TextStyle(
                color: const Color(0xff4A4C56),
                fontWeight: FontWeight.w500,
                fontSize: 16.sp,
              ),
            ),
            SizedBox(height: 20.h),
            Expanded(
              child: ListView.builder(
                itemCount: favoriteLemurs.length,
                itemBuilder: (BuildContext context, int index) {
                  final lemur = favoriteLemurs[index];
                  return Container(
                    margin: EdgeInsets.only(bottom: 16.h),
                    padding: EdgeInsets.all(12.w),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12.r),
                      border: Border.all(color: const Color(0xffEEEEEE)),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.08),
                          blurRadius: 1,
                          offset: const Offset(0, 1),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8.r),
                          child: Image.asset(
                            lemur['image'],
                            height: 60.h,
                            width: 60.h,
                            fit: BoxFit.cover,
                          ),
                        ),
                        SizedBox(width: 12.w),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Icon(
                                    Icons.star,
                                    size: 16.sp,
                                    color: Colors.orange,
                                  ),
                                  SizedBox(width: 4.w),
                                  Text(
                                    lemur['rating'].toString(),
                                    style: TextStyle(
                                      fontSize: 13.sp,
                                      color: Colors.grey.shade600,
                                    ),
                                  ),
                                ],
                              ),
                              Text(
                                lemur['name'],
                                style: TextStyle(
                                  fontSize: 15.sp,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.black,
                                ),
                              ),
                              SizedBox(height: 4.h),
                              Text(
                                lemur['location'],
                                style: TextStyle(
                                  fontSize: 13.sp,
                                  color: Colors.grey,
                                ),
                              ),
                              SizedBox(height: 4.h),
                            ],
                          ),
                        ),
                        Icon(Icons.favorite, color: Colors.red, size: 26.sp),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
