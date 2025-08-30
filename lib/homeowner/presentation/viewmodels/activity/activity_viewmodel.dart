import 'package:flutter/material.dart';

import '../../../domain/entities/activity/activity_data.dart';
import '../../../domain/usecases/activity/fetch_activity.dart';

class ActivityViewmodel extends ChangeNotifier {
  final FetchActivity fetchActivity;

  //ActivityViewmodel({required this.fetchActivity});

  ActivityViewmodel({required this.fetchActivity}) {
    fetchActivityJsonData();
  }

  bool isLoading = false;
  bool isError = false;
  String errorMessage = '';

  ActivityData? _activityData;

  ActivityData? get activityData => _activityData;

  Future<void> fetchActivityJsonData() async {
    debugPrint('[ViewModel] Fetching activity data...');
    isLoading = true;
    isError = false;
    errorMessage = '';
    notifyListeners();

    try {
      _activityData = await fetchActivity.call();
      final count = _activityData?.activities.length ?? 0;
      debugPrint(
        '[ViewModel] Activity data fetched successfully. Count: $count',
      );

      for (var i = 0; i < count; i++) {
        final activity = _activityData!.activities[i];
        debugPrint(
          '[Activity $i] ID: ${activity.id}, Type: ${activity.type}, Title: ${activity.title}',
        );
      }

      isLoading = false;
      notifyListeners();
    } catch (e) {
      debugPrint('[ViewModel] Error fetching activity data: $e');
      isLoading = false;
      isError = true;
      errorMessage = e.toString();
      notifyListeners();
    }
  }
}
