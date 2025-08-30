class AllCompleteAppointmentModel {
  bool? success;
  String? message;
  List<Data>? data;

  AllCompleteAppointmentModel({this.success, this.message, this.data});

  AllCompleteAppointmentModel.fromJson(Map<String, dynamic> json) {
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
  Voucher? voucher;
  String? sId;
  String? serviceId;
  UserId? userId;
  UserId? workerId;  // Updated to UserId for worker
  String? appointmentDate;
  String? status;
  int? price;
  String? notes;
  String? createdAt;
  List<Progress>? progress;
  String? updatedAt;
  int? iV;

  Data({
    this.voucher,
    this.sId,
    this.serviceId,
    this.userId,
    this.workerId,
    this.appointmentDate,
    this.status,
    this.price,
    this.notes,
    this.createdAt,
    this.progress,
    this.updatedAt,
    this.iV,
  });

  Data.fromJson(Map<String, dynamic> json) {
    voucher = json['voucher'] != null ? Voucher.fromJson(json['voucher']) : null;
    sId = json['_id'] as String?;
    serviceId = json['serviceId'] as String?;
    userId = json['userId'] != null ? UserId.fromJson(json['userId']) : null;
    workerId = json['workerId'] != null ? UserId.fromJson(json['workerId']) : null;  // Parse workerId as UserId
    appointmentDate = json['appointmentDate'] as String?;
    status = json['status'] as String?;
    price = _parseInt(json['price']);  // Handle double or int
    notes = json['notes'] as String?;
    createdAt = json['createdAt'] as String?;
    if (json['progress'] != null) {
      progress = <Progress>[];
      json['progress'].forEach((v) {
        progress!.add(Progress.fromJson(v));
      });
    }
    updatedAt = json['updatedAt'] as String?;
    iV = json['__v'] as int?;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (voucher != null) {
      data['voucher'] = voucher!.toJson();
    }
    data['_id'] = sId;
    data['serviceId'] = serviceId;
    if (userId != null) {
      data['userId'] = userId!.toJson();
    }
    if (workerId != null) {  // Serialize workerId as UserId
      data['workerId'] = workerId!.toJson();
    }
    data['appointmentDate'] = appointmentDate;
    data['status'] = status;
    data['price'] = price;
    data['notes'] = notes;
    data['createdAt'] = createdAt;
    if (progress != null) {
      data['progress'] = progress!.map((v) => v.toJson()).toList();
    }
    data['updatedAt'] = updatedAt;
    data['__v'] = iV;
    return data;
  }

  // Helper method to parse int from double or int
  int? _parseInt(dynamic value) {
    if (value == null) return null;
    if (value is int) return value;
    if (value is double) return value.toInt();
    if (value is String) {
      final parsed = double.tryParse(value);
      return parsed?.toInt();
    }
    return null;
  }
}

class Voucher {
  int? discountAmount;

  Voucher({this.discountAmount});

  Voucher.fromJson(Map<String, dynamic> json) {
    discountAmount = _parseInt(json['discountAmount']); // Handle double or int
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['discountAmount'] = discountAmount;
    return data;
  }

  // Helper method to parse int from double or int
  int? _parseInt(dynamic value) {
    if (value == null) return null;
    if (value is int) return value;
    if (value is double) return value.toInt();
    if (value is String) {
      final parsed = double.tryParse(value);
      return parsed?.toInt();
    }
    return null;
  }
}

class UserId {
  String? sId;
  String? name;
  String? email;
  String? address;
  String? avatar;

  UserId({this.sId, this.name, this.email, this.address, this.avatar});

  UserId.fromJson(Map<String, dynamic> json) {
    sId = json['_id'] as String?;
    name = json['name'] as String?;
    email = json['email'] as String?;
    address = json['address'] as String?;
    avatar = json['avatar'] as String?;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    data['name'] = name;
    data['email'] = email;
    data['address'] = address;
    data['avatar'] = avatar;
    return data;
  }
}

class Progress {
  String? stage;
  String? timestamp;
  String? image; // Changed from dynamic to String? for image URL
  String? sId;

  Progress({this.stage, this.timestamp, this.image, this.sId});

  Progress.fromJson(Map<String, dynamic> json) {
    stage = json['stage'] as String?;
    timestamp = json['timestamp'] as String?;
    image = json['image'] as String?; // Assume image is a URL string
    sId = json['_id'] as String?;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['stage'] = stage;
    data['timestamp'] = timestamp;
    data['image'] = image;
    data['_id'] = sId;
    return data;
  }
}
