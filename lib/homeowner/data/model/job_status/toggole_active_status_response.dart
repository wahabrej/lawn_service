// In the 'toggole_active_status_response.dart' file, import the correct `Jobrequests` class
import 'job_status_response.dart'; // Import from 'job_status_response.dart'

// Now the `Jobrequests` will be the same in both classes.
class ToggoleActiveStatusResponse {
  String? message;
  Service? service;

  ToggoleActiveStatusResponse({this.message, this.service});

  ToggoleActiveStatusResponse.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    service =
    json['service'] != null ? Service.fromJson(json['service']) : null;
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
  List<Jobrequests>? jobrequests;  // Use the Jobrequests from the correct import
  String? createdAt;
  String? updatedAt;
  int? iV;
  bool? active;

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
        this.iV,
        this.active});

  Service.fromJson(Map<String, dynamic> json) {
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
      jobrequests = <Jobrequests>[];  // Parse Jobrequests using the same type
      json['jobrequests'].forEach((v) {
        jobrequests!.add(Jobrequests.fromJson(v));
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
    data['active'] = this.active;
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
