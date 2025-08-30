import 'package:flutter/material.dart';
import 'package:lawn_lemur/lemur/presentation/view/profile_setup_lemure/screen/multi_step_screen_lemur.dart';
import '../../view/activity/screen/activity_screen.dart';
import '../../view/home/home_screen.dart';
import '../../view/my_job/screens/my_jobs_screen.dart';
class ParentScreensProvider extends ChangeNotifier {
  int _selectedIndex = 0;
  final List<Widget> _screens = [
    HomeScreen(), // Replace with your actual screen widgets
    MyJobsScreen(),
    ActivityScreen(),
    MultiStepScreenLemur(),
  ];

  int get selectedIndex => _selectedIndex;
  List<Widget> get screens => _screens;

  void onSelectedIndex(int index) {
    _selectedIndex = index;
    notifyListeners();
  }
}
