import 'dart:async';
import 'package:flutter/material.dart';

class ReliabilityScoreNotifier extends ChangeNotifier {
  // double progress = 0.0;
  // Timer? _timer;
  // final double reliability;
  //
  // ReliabilityScoreNotifier({this.reliability = 0.0}) {
  //   startProgress();
  // }
  //
  // void startProgress() {
  //   // Clamp reliability to ensure it's between 0 and 100
  //   final targetProgress = (reliability / 100).clamp(0.0, 1.0);
  //
  //   // Reset progress to 0 before starting animation
  //   progress = 0.0;
  //   _timer?.cancel(); // Cancel any existing timer
  //
  //   // Use a smaller increment for smoother animation
  //   const increment = 0.01;
  //   const durationMs = 20; // Faster updates for smoother animation
  //   final steps = (targetProgress / increment).ceil();
  //   var currentStep = 0;
  //
  //   _timer = Timer.periodic(const Duration(milliseconds: durationMs), (t) {
  //     if (currentStep < steps) {
  //       progress = (currentStep * increment).clamp(0.0, targetProgress);
  //       currentStep++;
  //       notifyListeners();
  //     } else {
  //       progress = targetProgress; // Ensure exact target is reached
  //       t.cancel();
  //       notifyListeners();
  //     }
  //   });
  // }
  //
  // @override
  // void dispose() {
  //   _timer?.cancel();
  //   super.dispose();
  // }
}