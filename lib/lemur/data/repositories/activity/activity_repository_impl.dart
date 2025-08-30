import 'package:flutter/material.dart';
import '../../../domain/entities/activity/activity_data.dart';
import '../../../domain/repositories/activity/activity_repository.dart';
import '../../datasources/remote/activity/activity_data_source.dart';

class ActivityRepositoryImpl implements ActivityRepository {
  final ActivityDataSource activityDataSource;

  ActivityRepositoryImpl({required this.activityDataSource});

  @override
  Future<ActivityData> fetchActivities() async {
    debugPrint('Fetching activity data in repository...');
    final data = await activityDataSource.getActivities();
    return data;
  }
}
