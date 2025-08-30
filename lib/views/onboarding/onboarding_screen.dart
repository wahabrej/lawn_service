import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../cors/routes/route_names.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});
  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;
  final List<Map<String, dynamic>> onboardingData = [
    {
      "image": 'assets/app_icons/onboarding_1.png',
      "title": 'Customers trust,\n Lemurs deliver.',
      "subtitle": "Book with confidence. Earn trust\n through service.",
    },
    {
      "image": 'assets/app_icons/onboarding_2.png',
      "title": "Post or Pick Jobs\nIt's That Simple",
      "subtitle":
          "Post lawn photo and details.\nNearby Lemurs claim jobs quickly.",
    },
    {
      "image": 'assets/app_icons/onboarding_3.png',
      "title": 'Earn Trust, Get\nPaid, Stay Rated',
      "subtitle": "Lemurs earn. customers\nreview. Everyone wins.",
    },
  ];
  void _goToLogin() {
    Navigator.pushReplacementNamed(context, RouteNames.chooseAccount);
  }

  void _goToChooseAccount() {
    Navigator.pushReplacementNamed(context, RouteNames.chooseAccount);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffFFFFFF),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: PageView.builder(
            controller: _pageController,
            itemCount: onboardingData.length,
            onPageChanged: (index) {
              setState(() => _currentPage = index);
            },
            itemBuilder: (context, index) {
              final data = onboardingData[index];
              final String title = data['title'] as String? ?? '';
              final String subtitle = data['subtitle'] as String? ?? '';
              final String image = data['image'] as String? ?? '';
              return SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(height: 40.h),
                    Text(
                      title,
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: const Color(0xff070707),
                        fontWeight: FontWeight.w600,
                        fontSize: 32.sp,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 12.h),
                    Text(
                      subtitle,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: const Color(0xff070707),
                        fontWeight: FontWeight.w400,
                        fontSize: 18.sp,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 62.h),
                    Image.asset(image, height: 280.h, fit: BoxFit.contain),
                    SizedBox(height: 62.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(
                        onboardingData.length,
                        (i) => AnimatedContainer(
                          duration: const Duration(milliseconds: 400),
                          margin: const EdgeInsets.symmetric(horizontal: 4),
                          width: _currentPage == i ? 49.w : 49.w,
                          height: 9.h,
                          decoration: BoxDecoration(
                            color:
                                _currentPage == i
                                    ? const Color(0xff8AB16A)
                                    : const Color(0xffFDF0CB),
                            borderRadius: BorderRadius.circular(10.r),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 40),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        TextButton(
                          onPressed: _goToLogin,
                          child: Text(
                            "Skip",
                            style: TextStyle(
                              fontSize: 16.sp,
                              color: Color(0xff777980),
                            ),
                          ),
                        ),
                        OutlinedButton(
                          style: OutlinedButton.styleFrom(
                            side: BorderSide(
                              color: const Color(0xff299C46),
                              width: 1.w,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(6),
                            ),
                            padding: EdgeInsets.symmetric(
                              horizontal: 24.w,
                              vertical: 12.h,
                            ),
                          ),
                          onPressed: () {
                            if (_currentPage < onboardingData.length - 1) {
                              _pageController.nextPage(
                                duration: const Duration(milliseconds: 300),
                                curve: Curves.easeInOut,
                              );
                            } else {
                              _goToChooseAccount();
                            }
                          },
                          child: Text(
                            _currentPage == onboardingData.length - 1
                                ? "Get Started"
                                : "Next",
                            style: TextStyle(
                              fontSize: 16.sp,
                              color: const Color(0xff299C46),
                            ),
                          ),
                        ),
                      ],
                    ),
                    //  SizedBox(height: 40.h),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
