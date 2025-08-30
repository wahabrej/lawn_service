import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lawn_lemur/lemur/presentation/view/profile/reliability_score/reliability_score_screen.dart';
import '../../../../lemur/presentation/view/profile/profile_screen.dart';
import '../../../../lemur/presentation/view/home/home_screen.dart';
import '../activity/screen/activity_screen.dart';
import '../earning/lemur_earning_screen.dart';
import '../my_job/screens/my_jobs_screen.dart';

class LemurParentScreen extends StatefulWidget {
  const LemurParentScreen({Key? key}) : super(key: key);
  @override
  State<LemurParentScreen> createState() => _LemurParentScreenState();
}

class _LemurParentScreenState extends State<LemurParentScreen> {
  int _currentIndex = 0;
  final List<Widget> _pages = const [
    HomeScreen(),
    MyJobsScreen(),
    LemurEarningScreen(),
    ReliabilityScoreScreen(),
    //ActivityScreen(),
    ProfileScreen(),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],
      bottomNavigationBar: ClipRRect(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(32.r),
          topRight: Radius.circular(32.r),
        ),
        child: BottomAppBar(
          color: const Color(0xFFE4EDDA),
          child: SizedBox(
            height: 80,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: List.generate(5, (index) {
                final isCenter = index == 2;

                final Map<int, Map<String, String>> tabData = {
                  0: {"icon": "assets/icons/home.png", "label": "Home"},
                  1: {
                    "icon": "assets/icons/my_jobs.png",
                    "label": "My Request",
                  },
                  2: {"icon": "assets/icons/earning.png", "label": "Earning"},
                  3: {"icon": "assets/icons/activity.png", "label": "Score"},
                  4: {"icon": "assets/icons/profile.png", "label": "Profile"},
                };
                final iconPath = tabData[index]!["icon"]!;
                final label = tabData[index]!["label"]!;
                final isSelected = _currentIndex == index;

                return Expanded(
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        _currentIndex = index;
                      });
                    },
                    behavior: HitTestBehavior.opaque,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(
                          iconPath,
                          width: 24,
                          height: 24,
                          color:
                              isSelected
                                  ? const Color(0xff299C46)
                                  : Colors.grey,
                        ),

                        const SizedBox(height: 4),
                        Text(
                          label,
                          style: TextStyle(
                            color:
                                isSelected
                                    ? const Color(0xff299C46)
                                    : Colors.grey,
                            fontSize: 12,
                            fontWeight:
                                isSelected
                                    ? FontWeight.w600
                                    : FontWeight.normal,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }),
            ),
          ),
        ),
      ),
    );
  }
}
