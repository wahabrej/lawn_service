class JobStatusResponse {
  int? count;
  List<Services>? services;
  Pagination? pagination;

  JobStatusResponse({this.count, this.services, this.pagination});

  JobStatusResponse.fromJson(Map<String, dynamic>? json) {
    if (json == null) return;

    count = json['count'] as int?;
    if (json['services'] != null && json['services'] is List) {
      services = <Services>[];
      json['services'].forEach((v) {
        if (v != null && v is Map<String, dynamic>) {
          services!.add(Services.fromJson(v));
        }
      });
    }
    pagination = json['pagination'] != null && json['pagination'] is Map<String, dynamic>
        ? Pagination.fromJson(json['pagination'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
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
  bool? active;
  List<Jobrequests>? jobrequests;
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
    this.active,
    this.jobrequests,
    this.createdAt,
    this.updatedAt,
    this.iV,
  });

  Services.fromJson(Map<String, dynamic>? json) {
    if (json == null) return;

    sId = json['_id'] as String?;
    address = json['address'] as String?;
    description = json['description'] as String?;
    size = json['size'] as String?;
    price = json['price'] as int?;
    date = json['date'] as String?;
    lawncoverphoto = json['lawncoverphoto'] as String?;
    userId = json['userId'] as String?;
    active = json['active'] as bool?;
    if (json['jobrequests'] != null && json['jobrequests'] is List) {
      jobrequests = <Jobrequests>[];
      json['jobrequests'].forEach((v) {
        if (v != null && v is Map<String, dynamic>) {
          jobrequests!.add(Jobrequests.fromJson(v));
        }
      });
    }
    createdAt = json['createdAt'] as String?;
    updatedAt = json['updatedAt'] as String?;
    iV = json['__v'] as int?;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    data['address'] = address;
    data['description'] = description;
    data['size'] = size;
    data['price'] = price;
    data['date'] = date;
    data['lawncoverphoto'] = lawncoverphoto;
    data['userId'] = userId;
    data['active'] = active;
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

  Jobrequests.fromJson(Map<String, dynamic>? json) {
    if (json == null) return;

    userId = json['userId'] as String?;
    status = json['status'] as String?;
    createdAt = json['createdAt'] as String?;
    sId = json['_id'] as String?;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['userId'] = userId;
    data['status'] = status;
    data['createdAt'] = createdAt;
    data['_id'] = sId;
    return data;
  }
}

class Pagination {
  int? total;
  int? page;
  int? limit;
  int? totalPages;

  Pagination({this.total, this.page, this.limit, this.totalPages});

  Pagination.fromJson(Map<String, dynamic>? json) {
    if (json == null) return;

    total = json['total'] as int?;
    page = json['page'] as int?;
    limit = json['limit'] as int?;
    totalPages = json['totalPages'] as int?;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['total'] = total;
    data['page'] = page;
    data['limit'] = limit;
    data['totalPages'] = totalPages;
    return data;
  }
}