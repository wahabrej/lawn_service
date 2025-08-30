import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lawn_lemur/cors/routes/route_names.dart';
import 'package:lawn_lemur/homeowner/presentation/view/home/widget/job_post_widget.dart';
import 'package:lawn_lemur/homeowner/presentation/view/home/widget/search_widget.dart';
import 'package:lawn_lemur/homeowner/presentation/view/home/widget/welcome_10_card.dart';
import '../../../../cors/services/location_service.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late final LocationService _locationService;
  String _currentAddress = 'Getting your current location...';

  @override
  void initState() {
    super.initState();
    _locationService = LocationService();
    _locationService.locationStream.listen((location) {
      setState(() {
        _currentAddress = location;
      });
    });
  }

  @override
  void dispose() {
    _locationService.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 15.h),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Image.asset(
                      'assets/icons/location.png',
                      height: 24.h,
                      width: 24.w,
                    ),
                    SizedBox(width: 8.w),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Home",
                          style: TextStyle(
                            color: const Color(0xff070707),
                            fontWeight: FontWeight.w600,
                            fontSize: 16.sp,
                          ),
                        ),
                        SizedBox(
                          width: MediaQuery.of(context).size.width * 0.6,
                          child: Text(
                            _currentAddress,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontWeight: FontWeight.w400,
                              fontSize: 14.sp,
                              color: const Color(0xff777980),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const Spacer(),
                    // GestureDetector(
                    //   onTap: () {
                    //     Navigator.pushNamed(
                    //       context,
                    //       RouteNames.notificationScreen,
                    //     );
                    //   },
                    //   child: Image.asset(
                    //     'assets/icons/notification.png',
                    //     height: 24.h,
                    //     width: 24.w,
                    //   ),
                    // ),
                  ],
                ),
                SizedBox(height: 21.h),
                const SearchWidget(),
                SizedBox(height: 21.h),
                const Welcome10Card(),
                SizedBox(height: 20.h),
                const JobPostWidget(),
                SizedBox(height: 20.h),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
