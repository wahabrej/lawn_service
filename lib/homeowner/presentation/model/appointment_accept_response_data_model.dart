class AppointmentAcceptResponseDataModel {
  String? message;
  Appointment? appointment;

  AppointmentAcceptResponseDataModel({this.message, this.appointment});

  AppointmentAcceptResponseDataModel.fromJson(Map<String, dynamic> json) {
    message = json['message'] as String?;
    appointment = json['appointment'] != null
        ? Appointment.fromJson(json['appointment'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['message'] = message;
    if (appointment != null) {
      data['appointment'] = appointment!.toJson();
    }
    return data;
  }
}

class Appointment {
  String? serviceId;
  String? userId;
  String? workerId;
  String? appointmentDate;
  String? status;
  int? price;
  String? notes;
  Voucher? voucher;
  String? sId;
  String? createdAt;
  List<Progress>? progress;
  String? updatedAt;
  int? iV;

  Appointment({
    this.serviceId,
    this.userId,
    this.workerId,
    this.appointmentDate,
    this.status,
    this.price,
    this.notes,
    this.voucher,
    this.sId,
    this.createdAt,
    this.progress,
    this.updatedAt,
    this.iV,
  });

  Appointment.fromJson(Map<String, dynamic> json) {
    serviceId = json['serviceId'] as String?;
    userId = json['userId'] as String?;
    workerId = json['workerId'] as String?;
    appointmentDate = json['appointmentDate'] as String?;
    status = json['status'] as String?;
    price = _parseInt(json['price']);
    notes = json['notes'] as String?;
    voucher = json['voucher'] != null ? Voucher.fromJson(json['voucher']) : null;
    sId = json['_id'] as String?;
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
    data['serviceId'] = serviceId;
    data['userId'] = userId;
    data['workerId'] = workerId;
    data['appointmentDate'] = appointmentDate;
    data['status'] = status;
    data['price'] = price;
    data['notes'] = notes;
    if (voucher != null) {
      data['voucher'] = voucher!.toJson();
    }
    data['_id'] = sId;
    data['createdAt'] = createdAt;
    if (progress != null) {
      data['progress'] = progress!.map((v) => v.toJson()).toList();
    }
    data['updatedAt'] = updatedAt;
    data['__v'] = iV;
    return data;
  }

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
    discountAmount = _parseInt(json['discountAmount']);
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['discountAmount'] = discountAmount;
    return data;
  }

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

class Progress {
  String? stage;
  String? timestamp;
  String? image;
  String? sId;

  Progress({this.stage, this.timestamp, this.image, this.sId});

  Progress.fromJson(Map<String, dynamic> json) {
    stage = json['stage'] as String?;
    timestamp = json['timestamp'] as String?;
    image = json['image'] as String?;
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