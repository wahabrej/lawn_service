class SearchResultResponse {
  bool? success;
  int? count;
  List<Data>? data;

  SearchResultResponse({this.success, this.count, this.data});

  SearchResultResponse.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    count = json['count'] is double
        ? (json['count'] as double?)?.toInt()
        : json['count'] is int
        ? json['count']
        : null;
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(Data.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['success'] = success;
    data['count'] = count;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Data {
  int? rating;
  int? reliability;
  int? totalJob;
  bool? topbadge;
  String? sId;
  String? name;
  String? email;
  String? address;
  String? apparment;
  String? city;
  String? state;
  String? zip;
  bool? isVerified;
  String? role;
  String? paymentMethod;
  String? customerId;
  String? country;
  bool? blacklist;
  bool? active;
  String? createdAt;
  String? updatedAt;
  int? iV;
  String? avatar;
  String? bio;
  String? lawnphoto;

  Data({
    this.rating,
    this.reliability,
    this.totalJob,
    this.topbadge,
    this.sId,
    this.name,
    this.email,
    this.address,
    this.apparment,
    this.city,
    this.state,
    this.zip,
    this.isVerified,
    this.role,
    this.paymentMethod,
    this.customerId,
    this.country,
    this.blacklist,
    this.active,
    this.createdAt,
    this.updatedAt,
    this.iV,
    this.avatar,
    this.bio,
    this.lawnphoto,
  });

  Data.fromJson(Map<String, dynamic> json) {
    rating = json['rating'] is double
        ? (json['rating'] as double?)?.toInt()
        : json['rating'] is int
        ? json['rating']
        : null;
    reliability = json['reliability'] is double
        ? (json['reliability'] as double?)?.toInt()
        : json['reliability'] is int
        ? json['reliability']
        : null;
    totalJob = json['total_job'] is double
        ? (json['total_job'] as double?)?.toInt()
        : json['total_job'] is int
        ? json['total_job']
        : null;
    topbadge = json['topbadge'];
    sId = json['_id'];
    name = json['name'];
    email = json['email'];
    address = json['address'];
    apparment = json['Apparment'];
    city = json['city'];
    state = json['state'];
    zip = json['zip'];
    isVerified = json['isVerified'];
    role = json['role'];
    paymentMethod = json['paymentMethod'];
    customerId = json['customerId'];
    country = json['country'];
    blacklist = json['blacklist'];
    active = json['active'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    iV = json['__v'] is double
        ? (json['__v'] as double?)?.toInt()
        : json['__v'] is int
        ? json['__v']
        : null;
    avatar = json['avatar'];
    bio = json['bio'];
    lawnphoto = json['lawnphoto'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['rating'] = rating;
    data['reliability'] = reliability;
    data['total_job'] = totalJob;
    data['topbadge'] = topbadge;
    data['_id'] = sId;
    data['name'] = name;
    data['email'] = email;
    data['address'] = address;
    data['Apparment'] = apparment;
    data['city'] = city;
    data['state'] = state;
    data['zip'] = zip;
    data['isVerified'] = isVerified;
    data['role'] = role;
    data['paymentMethod'] = paymentMethod;
    data['customerId'] = customerId;
    data['country'] = country;
    data['blacklist'] = blacklist;
    data['active'] = active;
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    data['__v'] = iV;
    data['avatar'] = avatar;
    data['bio'] = bio;
    data['lawnphoto'] = lawnphoto;
    return data;
  }
}