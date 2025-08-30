import '../../../domain/entities/home/home_entity.dart';

class HomeModel extends HomeEntity {
  HomeModel({required String title, required String message})
      : super(title: title, message: message);

  factory HomeModel.fromJson(Map<String, dynamic> json) {
    return HomeModel(
      title: json['title'],
      message: json['message'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'message': message,
    };
  }
}
