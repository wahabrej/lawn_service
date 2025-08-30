import '../../../domain/entities/my_jobs/user_info.dart';

class UserInfoModel extends UserInfo {
  UserInfoModel({
    required String name,
    required String avatar,
    required String address,
  }) : super(
    name: name,
    avatar: avatar,
    address: address,
  );

  factory UserInfoModel.fromJson(Map<String, dynamic> json) {
    return UserInfoModel(
      name: json['name'],
      avatar: json['avatar'],
      address: json['address'],
    );
  }

  Map<String, dynamic> toJson() => {
    'name': name,
    'avatar': avatar,
    'address': address,
  };
}
