import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:carousel_slider/carousel_slider.dart'; // Import carousel_slider package
import '../../../viewmodels/home/home_viewmodel.dart';

class Welcome10Card extends StatefulWidget {
  const Welcome10Card({super.key});

  @override
  Welcome10CardState createState() => Welcome10CardState();
}

class Welcome10CardState extends State<Welcome10Card> {
  late PageController _pageController;
  Timer? _timer;
  int _currentPageCount = 0;
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
    _pageController.addListener(() {
      setState(() {
        _currentPage = _pageController.page?.round() ?? 0;
      });
    });
  }

  void _startTimer(int pageCount) {
    _timer?.cancel();
    if (pageCount > 1) {
      _timer = Timer.periodic(const Duration(seconds: 3), (timer) {
        if (_pageController.hasClients) {
          int nextPage = _pageController.page!.round() + 1;
          if (nextPage >= pageCount) {
            _pageController.jumpToPage(0);
          } else {
            _pageController.nextPage(
              duration: const Duration(milliseconds: 400),
              curve: Curves.easeInOut,
            );
          }
        }
      });
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<HomeViewmodel>(
      builder: (context, homeProvider, _) {
        if (homeProvider.isPromoLoading) {
          return Container(
            height: 120.h,
            child: const Center(child: CircularProgressIndicator()),
          );
        } else if (homeProvider.errorMessage != null &&
            homeProvider.lastResponseStatus != 200) {
          return Container(
            height: 120.h,
            padding: EdgeInsets.all(16.r),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16.r),
              color: const Color(0xffFDF0CB),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Error: ${homeProvider.errorMessage}',
                  style: TextStyle(color: Colors.red, fontSize: 14.sp),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 8.h),
                TextButton(
                  onPressed: () => homeProvider.getpromcodemower(),
                  child: Text(
                    'Retry',
                    style: TextStyle(fontSize: 14.sp, color: Colors.blue),
                  ),
                ),
              ],
            ),
          );
        } else if (homeProvider.allPromoCodeModel?.promocodes?.isEmpty ?? true) {
          return Container(
            height: 120.h,
            padding: EdgeInsets.all(16.r),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16.r),
              color: const Color(0xffFDF0CB),
            ),
            child: Center(
              child: Text(
                'No promo codes available',
                style: TextStyle(
                  color: const Color(0xff4A4C56),
                  fontSize: 14.sp,
                ),
              ),
            ),
          );
        }

        final promoCodes = homeProvider.allPromoCodeModel!.promocodes!;
        if (promoCodes.length != _currentPageCount) {
          _currentPageCount = promoCodes.length;
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (mounted) {
              _startTimer(_currentPageCount);
            }
          });
        }

        return Container(
          height: 250.h, // Increased height for a better display
          child: Column(
            children: [
              Expanded(
                child: CarouselSlider.builder(
                  itemCount: promoCodes.length,
                  itemBuilder: (context, index, realIndex) {
                    final promo = promoCodes[index];
                    return Padding(
                      padding: EdgeInsets.symmetric(horizontal: 5.w),
                      child: Container(
                        padding: EdgeInsets.all(16.r),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16.r),
                          color: const Color(0xffFDF0CB),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    promo.title ?? 'No Title',
                                    style: TextStyle(
                                      color: const Color(0xff070707),
                                      fontSize: 18.sp,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  SizedBox(height: 8.h),
                                  Text(
                                    promo.description ?? 'No Description',
                                    style: TextStyle(
                                      color: const Color(0xff4A4C56),
                                      fontSize: 14.sp,
                                      fontWeight: FontWeight.w400,
                                    ),
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  SizedBox(height: 8.h),
                                  RichText(
                                    text: TextSpan(
                                      children: [
                                        TextSpan(
                                          text: 'Code: ',
                                          style: TextStyle(
                                            fontWeight: FontWeight.w600,
                                            color: const Color(0xff4A4C56),
                                          ),
                                        ),
                                        TextSpan(
                                          text: ' ${promo.code}',
                                          style: TextStyle(
                                            color: const Color(0xff4A4C56),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  SizedBox(height: 8.h),
                                  RichText(
                                    text: TextSpan(
                                      children: [
                                        TextSpan(
                                          text: 'Expires: ',
                                          style: TextStyle(
                                            fontWeight: FontWeight.w600,
                                            color: const Color(0xff4A4C56),
                                          ),
                                        ),
                                        TextSpan(
                                          text: ' ${promo.expiryDate?.split('T')[0] ?? 'N/A'}',
                                          style: TextStyle(
                                            color: const Color(0xff4A4C56),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(width: 12.w),
                            Image.asset(
                              'assets/images/dollar_image.png',
                              height: 70.h,
                              width: 70.w,
                              fit: BoxFit.contain,
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                  options: CarouselOptions(
                    height: 190.h,
                    viewportFraction: 1,
                    autoPlay: true,
                    enlargeCenterPage: true, // Enlarges the current item
                    onPageChanged: (index, reason) {
                      setState(() {
                        _currentPage = index;
                      });
                    },
                  ),
                ),
              ),
              if (promoCodes.length > 1) ...[
                SizedBox(height: 8.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(
                    promoCodes.length,
                        (index) => Container(
                      margin: EdgeInsets.symmetric(horizontal: 4.w),
                      width: _currentPage == index ? 12.w : 8.w,
                      height: 8.h,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: _currentPage == index
                            ? const Color(0xff070707)
                            : const Color(0xff4A4C56).withOpacity(0.4),
                      ),
                    ),
                  ),
                ),
              ],
            ],
          ),
        );
      },
    );
  }
}
