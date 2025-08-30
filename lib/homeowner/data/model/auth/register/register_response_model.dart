import '../../../../domain/entities/auth/register/register_response.dart';

class RegisterResponseModel extends RegisterResponse {
  RegisterResponseModel({required String message,required String sessionID}) : super(message: message,sessionID:sessionID );

  factory RegisterResponseModel.fromJson(Map<String, dynamic> json) {
    return RegisterResponseModel(
      message: json['message'] ?? '',
      sessionID: json['sessionID'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'message': message,
    };
  }
}
