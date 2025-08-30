class AllPendingRequestLemurModel {
  bool? success;
  int? count;
  List<Data>? data;

  AllPendingRequestLemurModel({this.success, this.count, this.data});

  AllPendingRequestLemurModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    count = json['count'];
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
    data['count'] = this.count;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Data {
  String? sId;
  String? address;
  String? description;
  String? size;
  int? price;
  String? date;
  String? lawncoverphoto;
  String? userId;
  bool? active;
  List<Jobrequests>? jobrequests;
  String? createdAt;
  String? updatedAt;
  int? iV;

  Data(
      {this.sId,
        this.address,
        this.description,
        this.size,
        this.price,
        this.date,
        this.lawncoverphoto,
        this.userId,
        this.active,
        this.jobrequests,
        this.createdAt,
        this.updatedAt,
        this.iV});

  Data.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    address = json['address'];
    description = json['description'];
    size = json['size'];
    price = json['price'];
    date = json['date'];
    lawncoverphoto = json['lawncoverphoto'];
    userId = json['userId'];
    active = json['active'];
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
    data['active'] = this.active;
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
