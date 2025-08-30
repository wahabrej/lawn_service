class LemurAllPendingRebookModel {
  String? message;
  List<Service>? service;

  LemurAllPendingRebookModel({this.message, this.service});

  LemurAllPendingRebookModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    if (json['service'] != null) {
      service = <Service>[];
      json['service'].forEach((v) {
        service!.add(new Service.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['message'] = this.message;
    if (this.service != null) {
      data['service'] = this.service!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Service {
  String? sId;
  ServiceId? serviceId;
  String? workerId;
  String? userId;
  String? status;
  int? price;
  String? notes;
  int? iV;

  Service(
      {this.sId,
        this.serviceId,
        this.workerId,
        this.userId,
        this.status,
        this.price,
        this.notes,
        this.iV});

  Service.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    serviceId = json['serviceId'] != null
        ? new ServiceId.fromJson(json['serviceId'])
        : null;
    workerId = json['workerId'];
    userId = json['userId'];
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
    data['workerId'] = this.workerId;
    data['userId'] = this.userId;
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
  String? lawncoverphoto;

  ServiceId({this.sId, this.address, this.lawncoverphoto});

  ServiceId.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    address = json['address'];
    lawncoverphoto = json['lawncoverphoto'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['_id'] = this.sId;
    data['address'] = this.address;
    data['lawncoverphoto'] = this.lawncoverphoto;
    return data;
  }
}
