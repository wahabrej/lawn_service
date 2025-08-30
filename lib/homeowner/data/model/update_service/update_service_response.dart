class UpdateServiceResponse {
  String? message;
  Service? service;

  UpdateServiceResponse({this.message, this.service});

  UpdateServiceResponse.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    service =
    json['service'] != null ? new Service.fromJson(json['service']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['message'] = this.message;
    if (this.service != null) {
      data['service'] = this.service!.toJson();
    }
    return data;
  }
}

class Service {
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

  Service(
      {this.sId,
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
        this.iV});

  Service.fromJson(Map<String, dynamic> json) {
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
