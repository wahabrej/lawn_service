class MowerRebookPendingPaybleModel {
  String? message;
  List<Rebooks>? rebooks;

  MowerRebookPendingPaybleModel({this.message, this.rebooks});

  MowerRebookPendingPaybleModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    if (json['rebooks'] != null) {
      rebooks = <Rebooks>[];
      json['rebooks'].forEach((v) {
        rebooks!.add(new Rebooks.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['message'] = this.message;
    if (this.rebooks != null) {
      data['rebooks'] = this.rebooks!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Rebooks {
  String? sId;
  ServiceId? serviceId;
  String? userId;
  WorkerId? workerId;
  String? status;
  int? price;
  String? notes;
  int? iV;

  Rebooks({
    this.sId,
    this.serviceId,
    this.userId,
    this.workerId,
    this.status,
    this.price,
    this.notes,
    this.iV,
  });

  Rebooks.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    serviceId =
        json['serviceId'] != null
            ? new ServiceId.fromJson(json['serviceId'])
            : null;
    userId = json['userId'];
    workerId =
        json['workerId'] != null
            ? new WorkerId.fromJson(json['workerId'])
            : null;
    status = json['status'];
    price = json['price'];
    notes = json['notes'];
    iV = json['__v'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['_id'] = this.sId;
    if (this.serviceId != null) {
      data['serviceId'] = this.serviceId!.toJson();
    }
    data['userId'] = this.userId;
    if (this.workerId != null) {
      data['workerId'] = this.workerId!.toJson();
    }
    data['status'] = this.status;
    data['price'] = this.price;
    data['notes'] = this.notes;
    data['__v'] = this.iV;
    return data;
  }
}

class ServiceId {
  String? sId;
  String? address;
  String? description;
  String? size;
  int? price;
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
    price = json['price'];
    date = json['date'];
    lawncoverphoto = json['lawncoverphoto'];
    userId = json['userId'];
    if (json['jobrequests'] != null) {
      jobrequests = <Jobrequests>[];
      json['jobrequests'].forEach((v) {
        jobrequests!.add(new Jobrequests.fromJson(v));
      });
    }
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    iV = json['__v'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['_id'] = this.sId;
    data['address'] = this.address;
    data['description'] = this.description;
    data['size'] = this.size;
    data['price'] = this.price;
    data['date'] = this.date;
    data['lawncoverphoto'] = this.lawncoverphoto;
    data['userId'] = this.userId;
    if (this.jobrequests != null) {
      data['jobrequests'] = this.jobrequests!.map((v) => v.toJson()).toList();
    }
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['__v'] = this.iV;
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
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userId'] = this.userId;
    data['status'] = this.status;
    data['createdAt'] = this.createdAt;
    data['_id'] = this.sId;
    return data;
  }
}

class WorkerId {
  String? sId;
  String? name;
  String? address;
  String? avatar;

  WorkerId({this.sId, this.name, this.address, this.avatar});

  WorkerId.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    name = json['name'];
    address = json['address'];
    avatar = json['avatar'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['_id'] = this.sId;
    data['name'] = this.name;
    data['address'] = this.address;
    data['avatar'] = this.avatar;
    return data;
  }
}
