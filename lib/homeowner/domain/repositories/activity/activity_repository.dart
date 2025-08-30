import '../../entities/activity/activity_data.dart';

abstract class ActivityRepository {
  Future<ActivityData> fetchActivities();
}
