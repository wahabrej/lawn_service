class ConfirmAppointmentModel {
  String? message;
  List<Appointments>? appointments;

  ConfirmAppointmentModel({this.message, this.appointments});

  ConfirmAppointmentModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    if (json['appointments'] != null) {
      appointments = <Appointments>[];
      json['appointments'].forEach((v) {
        appointments!.add(Appointments.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['message'] = message;
    if (appointments != null) {
      data['appointments'] = appointments!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Appointments {
  Voucher? voucher;
  String? sId;
  ServiceId? serviceId;
  String? userId;
  String? workerId;
  String? appointmentDate;
  String? status;
  int? price;
  String? notes;
  String? createdAt;
  List<Progress>? progress; // Changed from List<Null> to List<Progress>
  String? updatedAt;
  int? iV;

  Appointments({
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

  Appointments.fromJson(Map<String, dynamic> json) {
    voucher = json['voucher'] != null ? Voucher.fromJson(json['voucher']) : null;
    sId = json['_id'];
    serviceId = json['serviceId'] != null ? ServiceId.fromJson(json['serviceId']) : null;
    userId = json['userId'];
    workerId = json['workerId'];
    appointmentDate = json['appointmentDate'];
    status = json['status'];
    price = json['price'];
    notes = json['notes'];
    createdAt = json['createdAt'];
    if (json['progress'] != null) {
      progress = <Progress>[];
      json['progress'].forEach((v) {
        progress!.add(Progress.fromJson(v));
      });
    }
    updatedAt = json['updatedAt'];
    iV = json['__v'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (voucher != null) {
      data['voucher'] = voucher!.toJson();
    }
    data['_id'] = sId;
    if (serviceId != null) {
      data['serviceId'] = serviceId!.toJson();
    }
    data['userId'] = userId;
    data['workerId'] = workerId;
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
}

class Voucher {
  int? discountAmount;

  Voucher({this.discountAmount});

  Voucher.fromJson(Map<String, dynamic> json) {
    discountAmount = json['discountAmount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['discountAmount'] = discountAmount;
    return data;
  }
}

class ServiceId {
  String? sId;
  String? address;
  String? lawncoverphoto;

  ServiceId({this.sId, this.address, this.lawncoverphoto});

  ServiceId.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    address = json['address'];
    lawncoverphoto = json['lawncoverphoto'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    data['address'] = address;
    data['lawncoverphoto'] = lawncoverphoto;
    return data;
  }
}

class Progress {
  // Define fields based on the actual structure of progress data
  String? description; // Example field
  String? timestamp; // Example field

  Progress({this.description, this.timestamp});

  Progress.fromJson(Map<String, dynamic> json) {
    description = json['description'];
    timestamp = json['timestamp'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['description'] = description;
    data['timestamp'] = timestamp;
    return data;
  }
}