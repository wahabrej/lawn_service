class SingleApppointmentDataModel {
  bool? success;
  String? message;
  Data? data;

  SingleApppointmentDataModel({this.success, this.message, this.data});

  SingleApppointmentDataModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['success'] = success;
    data['message'] = message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  Voucher? voucher;
  String? sId;
  ServiceId? serviceId;
  String? userId;
  WorkerId? workerId;
  String? appointmentDate;
  String? status;
  double? price;
  String? notes;
  String? createdAt;
  List<Progress>? progress;
  String? updatedAt;
  int? iV;
  String? beforeImageUrl; // Add field for before image
  String? afterImageUrl;  // Add field for after image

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
    this.beforeImageUrl,
    this.afterImageUrl,
  });

  Data.fromJson(Map<String, dynamic> json) {
    voucher = json['voucher'] != null ? Voucher.fromJson(json['voucher']) : null;
    sId = json['_id'];
    serviceId = json['serviceId'] != null ? ServiceId.fromJson(json['serviceId']) : null;
    userId = json['userId'];
    workerId = json['workerId'] != null ? WorkerId.fromJson(json['workerId']) : null;
    appointmentDate = json['appointmentDate'];
    status = json['status'];
    price = (json['price'] is int) ? (json['price'] as int).toDouble() : json['price'];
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
    beforeImageUrl = json['beforeImageUrl']; // Parse before image URL
    afterImageUrl = json['afterImageUrl'];   // Parse after image URL
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    if (voucher != null) {
      data['voucher'] = voucher!.toJson();
    }
    data['_id'] = sId;
    if (serviceId != null) {
      data['serviceId'] = serviceId!.toJson();
    }
    data['userId'] = userId;
    if (workerId != null) {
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
    data['beforeImageUrl'] = beforeImageUrl; // Serialize before image URL
    data['afterImageUrl'] = afterImageUrl;   // Serialize after image URL
    return data;
  }
}

class Progress {
  String? status;
  String? timestamp;
  String? description;

  Progress({this.status, this.timestamp, this.description});

  Progress.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    timestamp = json['timestamp'];
    description = json['description'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['status'] = status;
    data['timestamp'] = timestamp;
    data['description'] = description;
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
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['discountAmount'] = discountAmount;
    return data;
  }
}

class ServiceId {
  String? sId;
  String? address;
  String? description;
  String? size;
  double? price;
  String? date;
  String? lawncoverphoto;
  String? userId;
  List<Jobrequests>? jobrequests;
  String? createdAt;
  String? updatedAt;
  int? iV;

  ServiceId({
    this.sId,
    this.address,
    this.description,
    this.size,
    this.price,
    this.date,
    this.lawncoverphoto,
    this.userId,
    this.jobrequests,
    this.createdAt,
    this.updatedAt,
    this.iV,
  });

  ServiceId.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    address = json['address'];
    description = json['description'];
    size = json['size'];
    price = (json['price'] is int) ? (json['price'] as int).toDouble() : json['price'];
    date = json['date'];
    lawncoverphoto = json['lawncoverphoto'];
    userId = json['userId'];
    if (json['jobrequests'] != null) {
      jobrequests = <Jobrequests>[];
      json['jobrequests'].forEach((v) {
        jobrequests!.add(Jobrequests.fromJson(v));
      });
    }
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    iV = json['__v'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['_id'] = sId;
    data['address'] = address;
    data['description'] = description;
    data['size'] = size;
    data['price'] = price;
    data['date'] = date;
    data['lawncoverphoto'] = lawncoverphoto;
    data['userId'] = userId;
    if (jobrequests != null) {
      data['jobrequests'] = jobrequests!.map((v) => v.toJson()).toList();
    }
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    data['__v'] = iV;
    return data;
  }
}

class Jobrequests {
  String? userId;
  String? status;
  String? createdAt;
  String? sId;

  Jobrequests({this.userId, this.status, this.createdAt, this.sId});

  Jobrequests.fromJson(Map<String, dynamic> json) {
    userId = json['userId'];
    status = json['status'];
    createdAt = json['createdAt'];
    sId = json['_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['userId'] = userId;
    data['status'] = status;
    data['createdAt'] = createdAt;
    data['_id'] = sId;
    return data;
  }
}

class WorkerId {
  String? sId;
  String? name;
  String? email;
  String? address;
  String? avatar;

  WorkerId({this.sId, this.name, this.email, this.address, this.avatar});

  WorkerId.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    name = json['name'];
    email = json['email'];
    address = json['address'];
    avatar = json['avatar'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['_id'] = sId;
    data['name'] = name;
    data['email'] = email;
    data['address'] = address;
    data['avatar'] = avatar;
    return data;
  }
}
