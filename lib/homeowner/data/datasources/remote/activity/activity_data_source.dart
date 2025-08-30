import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

import '../../../model/activity/activity_data_model.dart';

abstract class ActivityDataSource {
  Future<ActivityItemListModel> getActivities();
}

class ActivityDataSourceImpl implements ActivityDataSource {
  @override
  Future<ActivityItemListModel> getActivities() async {
    final jsonString = await rootBundle.loadString(
      'assets/dummy_data/activity_data.json',
    );
    debugPrint('Loading activity data from JSON file...');
    final Map<String, dynamic> jsonMap = json.decode(jsonString);
    return ActivityItemListModel.fromJson(jsonMap);
  }
}
