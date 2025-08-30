class AllJobsModel {
  int? count;
  List<Services>? services;
  Pagination? pagination;

  AllJobsModel({this.count, this.services, this.pagination});

  AllJobsModel.fromJson(Map<String, dynamic> json) {
    count = json['count'];
    if (json['services'] != null) {
      services = <Services>[];
      json['services'].forEach((v) {
        services!.add(Services.fromJson(v));
      });
    }
    pagination = json['pagination'] != null
        ? Pagination.fromJson(json['pagination'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['count'] = count;
    if (services != null) {
      data['services'] = services!.map((v) => v.toJson()).toList();
    }
    if (pagination != null) {
      data['pagination'] = pagination!.toJson();
    }
    return data;
  }
}

class Services {
  String? sId;
  String? address;
  String? description;
  String? size;
  int? price;
  String? date;
  String? lawncoverphoto;
  String? userId;
  List<Map<String, dynamic>>? jobrequests;
  String? createdAt;
  String? updatedAt;
  int? iV;

  Services({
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

  Services.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    address = json['address'];
    description = json['description'];
    size = json['size'];
    price = json['price'];
    date = json['date'];
    lawncoverphoto = json['lawncoverphoto'];
    userId = json['userId'];
    if (json['jobrequests'] != null) {
      jobrequests = <Map<String, dynamic>>[];
      json['jobrequests'].forEach((v) {
        jobrequests!.add(Map<String, dynamic>.from(v));
      });
    }
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    iV = json['__v'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['_id'] = sId;
    data['address'] = address;
    data['description'] = description;
    data['size'] = size;
    data['price'] = price;
    data['date'] = date;
    data['lawncoverphoto'] = lawncoverphoto;
    data['userId'] = userId;
    if (jobrequests != null) {
      data['jobrequests'] = jobrequests!.map((v) => v).toList();
    }
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    data['__v'] = iV;
    return data;
  }
}

class Pagination {
  int? total;
  int? page;
  int? limit;
  int? totalPages;

  Pagination({this.total, this.page, this.limit, this.totalPages});

  Pagination.fromJson(Map<String, dynamic> json) {
    total = json['total'];
    page = json['page'];
    limit = json['limit'];
    totalPages = json['totalPages'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['total'] = total;
    data['page'] = page;
    data['limit'] = limit;
    data['totalPages'] = totalPages;
    return data;
  }
}