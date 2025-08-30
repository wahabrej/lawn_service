class SearchJobResponse {
  bool? success;
  int? count;
  List<SearchData>? data;

  SearchJobResponse({this.success, this.count, this.data});

  SearchJobResponse.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    count = json['count'];
    if (json['data'] != null) {
      data = <SearchData>[];
      json['data'].forEach((v) {
        data!.add(new SearchData.fromJson(v));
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

class SearchData {
  String? sId;
  String? address;
  String? description;
  String? size;
  int? price;
  String? date;
  String? lawncoverphoto;
  UserId? userId;
  List<Jobrequests>? jobrequests;
  String? createdAt;
  String? updatedAt;
  int? iV;
  bool? active;

  SearchData(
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

  SearchData.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    address = json['address'];
    description = json['description'];
    size = json['size'];
    price = json['price'];
    date = json['date'];
    lawncoverphoto = json['lawncoverphoto'];
    userId =
    json['userId'] != null ? new UserId.fromJson(json['userId']) : null;
    if (json['jobrequests'] != null) {
      jobrequests = <Jobrequests>[];
      json['jobrequests'].forEach((v) {
        jobrequests!.add(new Jobrequests.fromJson(v));
      });
    }
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    iV = json['__v'];
    active = json['active'];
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
    if (this.userId != null) {
      data['userId'] = this.userId!.toJson();
    }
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

class UserId {
  int? referralServiceCount;
  String? sId;
  String? name;
  String? email;
  String? address;
  String? apparment;
  String? city;
  String? state;
  String? zip;
  String? bio;
  bool? isVerified;
  Null? resetPasswordToken;
  Null? resetPasswordExpires;
  String? role;
  int? rating;
  int? reliability;
  int? totalJob;
  bool? topbadge;
  String? avatar;
  Null? paymentMethod;
  String? customerId;
  String? stripeAccountId;
  String? country;
  bool? blacklist;
  bool? active;
  Null? referredBy;
  int? referralCount;
  int? earnedServices;
  String? referralCode;
  String? createdAt;
  String? updatedAt;
  int? iV;
  String? lawnphoto;

  UserId(
      {this.referralServiceCount,
        this.sId,
        this.name,
        this.email,
        this.address,
        this.apparment,
        this.city,
        this.state,
        this.zip,
        this.bio,
        this.isVerified,
        this.resetPasswordToken,
        this.resetPasswordExpires,
        this.role,
        this.rating,
        this.reliability,
        this.totalJob,
        this.topbadge,
        this.avatar,
        this.paymentMethod,
        this.customerId,
        this.stripeAccountId,
        this.country,
        this.blacklist,
        this.active,
        this.referredBy,
        this.referralCount,
        this.earnedServices,
        this.referralCode,
        this.createdAt,
        this.updatedAt,
        this.iV,
        this.lawnphoto});

  UserId.fromJson(Map<String, dynamic> json) {
    referralServiceCount = json['referralServiceCount'];
    sId = json['_id'];
    name = json['name'];
    email = json['email'];
    address = json['address'];
    apparment = json['Apparment'];
    city = json['city'];
    state = json['state'];
    zip = json['zip'];
    bio = json['bio'];
    isVerified = json['isVerified'];
    resetPasswordToken = json['resetPasswordToken'];
    resetPasswordExpires = json['resetPasswordExpires'];
    role = json['role'];
    rating = json['rating'];
    reliability = json['reliability'];
    totalJob = json['total_job'];
    topbadge = json['topbadge'];
    avatar = json['avatar'];
    paymentMethod = json['paymentMethod'];
    customerId = json['customerId'];
    stripeAccountId = json['stripeAccountId'];
    country = json['country'];
    blacklist = json['blacklist'];
    active = json['active'];
    referredBy = json['referredBy'];
    referralCount = json['referralCount'];
    earnedServices = json['earnedServices'];
    referralCode = json['referralCode'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    iV = json['__v'];
    lawnphoto = json['lawnphoto'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['referralServiceCount'] = this.referralServiceCount;
    data['_id'] = this.sId;
    data['name'] = this.name;
    data['email'] = this.email;
    data['address'] = this.address;
    data['Apparment'] = this.apparment;
    data['city'] = this.city;
    data['state'] = this.state;
    data['zip'] = this.zip;
    data['bio'] = this.bio;
    data['isVerified'] = this.isVerified;
    data['resetPasswordToken'] = this.resetPasswordToken;
    data['resetPasswordExpires'] = this.resetPasswordExpires;
    data['role'] = this.role;
    data['rating'] = this.rating;
    data['reliability'] = this.reliability;
    data['total_job'] = this.totalJob;
    data['topbadge'] = this.topbadge;
    data['avatar'] = this.avatar;
    data['paymentMethod'] = this.paymentMethod;
    data['customerId'] = this.customerId;
    data['stripeAccountId'] = this.stripeAccountId;
    data['country'] = this.country;
    data['blacklist'] = this.blacklist;
    data['active'] = this.active;
    data['referredBy'] = this.referredBy;
    data['referralCount'] = this.referralCount;
    data['earnedServices'] = this.earnedServices;
    data['referralCode'] = this.referralCode;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['__v'] = this.iV;
    data['lawnphoto'] = this.lawnphoto;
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
