import 'package:flutter/material.dart';
import '../../view/activity/screen/activity_screen.dart';
import '../../view/home/home_screen.dart';
import '../../view/my_job/screens/my_jobs_screen.dart';
import '../../view/profile_setup/screen/profile_setup_screen.dart';
class ParentScreensProvider extends ChangeNotifier {
  int _selectedIndex = 0;
  final List<Widget> _screens = [
    HomeScreen(), // Replace with your actual screen widgets
    MyJobsScreen(),
    ActivityScreen(),
    ProfileSetup(),
  ];

  int get selectedIndex => _selectedIndex;
  List<Widget> get screens => _screens;

  void onSelectedIndex(int index) {
    _selectedIndex = index;
    notifyListeners();
  }
}
