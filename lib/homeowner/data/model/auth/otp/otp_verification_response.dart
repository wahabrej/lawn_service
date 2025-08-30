import '../../../../domain/entities/user/user.dart' as domain;

class OtpVerificationResponse {
  final String message;
  final String token;
  final UserModel user;

  OtpVerificationResponse({
    required this.message,
    required this.token,
    required this.user,
  });

  factory OtpVerificationResponse.fromJson(Map<String, dynamic> json) {
    return OtpVerificationResponse(
      message: json['message'],
      token: json['token'],
      user: UserModel.fromJson(json['user']),
    );
  }
}

class UserModel extends domain.User {
  UserModel({
    required String id,
    required String name,
    required String email,
    String? address,
    String? apartment,
    String? city,
    String? state,
    String? zip,
    required bool isVerified,
    String? resetPasswordToken,
    String? resetPasswordExpires,
    required String role,
    String? paymentMethod,
    String? customerId,
    String? country,
    required bool blacklist,
    required bool active,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super(
    id: id,
    name: name,
    email: email,
    address: address,
    apartment: apartment,
    city: city,
    state: state,
    zip: zip,
    isVerified: isVerified,
    resetPasswordToken: resetPasswordToken,
    resetPasswordExpires: resetPasswordExpires,
    role: role,
    paymentMethod: paymentMethod,
    customerId: customerId,
    country: country,
    blacklist: blacklist,
    active: active,
    createdAt: createdAt,
    updatedAt: updatedAt,
  );

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['_id'],
      name: json['name'],
      email: json['email'],
      address: json['address'],
      apartment: json['Apparment'],
      city: json['city'],
      state: json['state'],
      zip: json['zip'],
      isVerified: json['isVerified'],
      resetPasswordToken: json['resetPasswordToken'],
      resetPasswordExpires: json['resetPasswordExpires'],
      role: json['role'],
      paymentMethod: json['paymentMethod'],
      customerId: json['customerId'],
      country: json['country'],
      blacklist: json['blacklist'],
      active: json['active'],
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: DateTime.parse(json['updatedAt']),
    );
  }
}
