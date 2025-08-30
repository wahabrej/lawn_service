import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lawn_lemur/cors/routes/route_names.dart';
import 'package:lawn_lemur/cors/services/user_type_storage.dart';
import '../../homeowner/presentation/view/navigation/bottom_nav_screen.dart';
import '../onboarding/onboarding_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;
  late UserTypeStorage _userTypeStorage;

  @override
  void initState() {
    super.initState();
    _userTypeStorage = UserTypeStorage();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    );
    _animation = CurvedAnimation(parent: _controller, curve: Curves.easeIn);
    _controller.forward();

    _navigateToNextScreen();
  }

  Future<void> _navigateToNextScreen() async {
    // Get token from SharedPreferences
    final token = await _getToken();

    // Wait for the splash delay
    await Future.delayed(const Duration(seconds: 3));

    debugPrint(
      "====================User token jotacrome==============${token}",
    );
    // Check if user is logged in (token exists)
    if (token != null && token.isNotEmpty) {
      // Get the user type from the UserTypeStorage
      final userType = await _userTypeStorage.getUserType();

      // Navigate based on user type
      if (userType == "user") {
        Navigator.pushReplacementNamed(context, RouteNames.parentScreens);
      } else if (userType == "worker") {
        Navigator.pushNamed(context, RouteNames.lemur_parentScreens);
      } else {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => OnboardingScreen()),
        );
      }
    } else {
      // If no token, navigate to onboarding screen
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => OnboardingScreen()),
      );
    }
  }

  Future<String?> _getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('token');
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffFDF0CB),
      body: Stack(
        children: [
          Center(
            child: FadeTransition(
              opacity: _animation,
              child: SizedBox(
                height: 200.h,
                width: 286.w,
                child: Image.asset(
                  'assets/app_icons/splash.png',
                  scale: 4,
                  fit: BoxFit.contain,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
