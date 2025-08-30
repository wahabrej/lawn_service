// pending_request_model.dart

class PendingRequestModel {
  bool? success;
  String? message;
  List<Data>? data;

  PendingRequestModel({this.success, this.message, this.data});

  PendingRequestModel.fromJson(Map<String, dynamic> json) {
    success = json['success'] as bool?;
    message = json['message'] as String?;
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(Data.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['success'] = success;
    data['message'] = message;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Data {
  String? userId;
  String? status;
  String? createdAt;
  String? sId;
  String? serviceId;
  int? servicePrice; // Kept as int? since it seems to be an integer in the JSON
  String? avatar;
  String? userAddress;
  String? userName;
  String? userEmail;

  Data({
    this.userId,
    this.status,
    this.createdAt,
    this.sId,
    this.serviceId,
    this.servicePrice,
    this.avatar,
    this.userAddress,
    this.userName,
    this.userEmail,
  });

  Data.fromJson(Map<String, dynamic> json) {
    userId = json['userId']?.toString(); // Convert to String to handle null or non-string values
    status = json['status']?.toString();
    createdAt = json['createdAt']?.toString();
    sId = json['_id']?.toString();
    serviceId = json['serviceId']?.toString();
    // Handle servicePrice carefully to avoid type mismatch
    servicePrice = json['servicePrice'] is int
        ? json['servicePrice']
        : int.tryParse(json['servicePrice'].toString());
    avatar = json['avatar']?.toString();
    userAddress = json['userAddress']?.toString();
    userName = json['userName']?.toString();
    userEmail = json['userEmail']?.toString();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['userId'] = userId;
    data['status'] = status;
    data['createdAt'] = createdAt;
    data['_id'] = sId;
    data['serviceId'] = serviceId;
    data['servicePrice'] = servicePrice;
    data['avatar'] = avatar;
    data['userAddress'] = userAddress;
    data['userName'] = userName;
    data['userEmail'] = userEmail;
    return data;
  }
}