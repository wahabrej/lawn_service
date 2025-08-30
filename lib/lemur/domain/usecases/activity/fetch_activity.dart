import '../../entities/activity/activity_data.dart';
import '../../repositories/activity/activity_repository.dart';

class FetchActivity {
  final ActivityRepository activityRepository;

  FetchActivity(this.activityRepository);

  Future<ActivityData> call() async {
    return await activityRepository.fetchActivities();
  }
}
