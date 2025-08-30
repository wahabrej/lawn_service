
import '../../../domain/entities/activity/activity_data.dart';
import '../../../domain/entities/activity/activity_item.dart';
import 'activity_item_model.dart';

class ActivityItemListModel extends ActivityData {
  ActivityItemListModel({required List<ActivityItem> activities})
      : super(activities: activities);

  factory ActivityItemListModel.fromJson(Map<String, dynamic> json) {
    return ActivityItemListModel(
      activities: (json['activities'] as List)
          .map((item) => ActivityItemModel.fromJson(item))
          .toList(),
    );
  }
}
