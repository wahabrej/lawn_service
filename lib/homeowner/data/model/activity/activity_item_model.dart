
import '../../../domain/entities/activity/activity_item.dart';

class ActivityItemModel extends ActivityItem {
  ActivityItemModel({
    required int id,
    required String type,
    required String title,
    required String message,
    required String time,
  }) : super(
    id: id,
    type: type,
    title: title,
    message: message,
    time: time,
  );

  factory ActivityItemModel.fromJson(Map<String, dynamic> json) {
    return ActivityItemModel(
      id: json['id'],
      type: json['type'],
      title: json['title'],
      message: json['message'],
      time: json['time'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'type': type,
      'title': title,
      'message': message,
      'time': time,
    };
  }
}
