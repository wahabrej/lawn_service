class ProgressJobResponse {
  bool? success;
  String? message;
  List<Data>? data;

  ProgressJobResponse({this.success, this.message, this.data});

  ProgressJobResponse.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['success'] = this.success;
    data['message'] = this.message;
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
  WorkerId? workerId;  // Updated to WorkerId type
  String? appointmentDate;
  String? status;
  int? price;
  String? notes;
  String? createdAt;
  List<Progress>? progress;
  String? updatedAt;
  int? iV;

  Data(
      {this.voucher,
        this.sId,
        this.serviceId,
        this.userId,
        this.workerId,  // Updated to WorkerId type
        this.appointmentDate,
        this.status,
        this.price,
        this.notes,
        this.createdAt,
        this.progress,
        this.updatedAt,
        this.iV});

  Data.fromJson(Map<String, dynamic> json) {
    voucher = json['voucher'] != null ? new Voucher.fromJson(json['voucher']) : null;
    sId = json['_id'];
    serviceId = json['serviceId'];
    userId = json['userId'] != null ? new UserId.fromJson(json['userId']) : null;
    workerId = json['workerId'] != null ? new WorkerId.fromJson(json['workerId']) : null;  // Updated
    appointmentDate = json['appointmentDate'];
    status = json['status'];
    price = json['price'];
    notes = json['notes'];
    createdAt = json['createdAt'];
    if (json['progress'] != null) {
      progress = <Progress>[];
      json['progress'].forEach((v) {
        progress!.add(new Progress.fromJson(v));
      });
    }
    updatedAt = json['updatedAt'];
    iV = json['__v'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.voucher != null) {
      data['voucher'] = this.voucher!.toJson();
    }
    data['_id'] = this.sId;
    data['serviceId'] = this.serviceId;
    if (this.userId != null) {
      data['userId'] = this.userId!.toJson();
    }
    if (this.workerId != null) {  // Updated
      data['workerId'] = this.workerId!.toJson();
    }
    data['appointmentDate'] = this.appointmentDate;
    data['status'] = this.status;
    data['price'] = this.price;
    data['notes'] = this.notes;
    data['createdAt'] = this.createdAt;
    if (this.progress != null) {
      data['progress'] = this.progress!.map((v) => v.toJson()).toList();
    }
    data['updatedAt'] = this.updatedAt;
    data['__v'] = this.iV;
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
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['discountAmount'] = this.discountAmount;
    return data;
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
    sId = json['_id'];
    name = json['name'];
    email = json['email'];
    address = json['address'];
    avatar = json['avatar'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['_id'] = this.sId;
    data['name'] = this.name;
    data['email'] = this.email;
    data['address'] = this.address;
    data['avatar'] = this.avatar;
    return data;
  }
}

// New class to handle worker information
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
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['_id'] = this.sId;
    data['name'] = this.name;
    data['email'] = this.email;
    data['address'] = this.address;
    data['avatar'] = this.avatar;
    return data;
  }
}

class Progress {
  String? stage;
  String? timestamp;
  String? image;
  String? sId;

  Progress({this.stage, this.timestamp, this.image, this.sId});

  Progress.fromJson(Map<String, dynamic> json) {
    stage = json['stage'];
    timestamp = json['timestamp'];
    image = json['image'];
    sId = json['_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['stage'] = this.stage;
    data['timestamp'] = this.timestamp;
    data['image'] = this.image;
    data['_id'] = this.sId;
    return data;
  }
}
