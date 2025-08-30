class LoginResponseModel {
  String? message;
  User? user;
  String? token;

  LoginResponseModel({this.message, this.user, this.token});

  LoginResponseModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    user = json['user'] != null ? new User.fromJson(json['user']) : null;
    token = json['token'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['message'] = this.message;
    if (this.user != null) {
      data['user'] = this.user!.toJson();
    }
    data['token'] = this.token;
    return data;
  }
}

class User {
  Null? bio;
  String? sId;
  String? name;
  String? email;
  String? address;
  Null? apparment;
  Null? city;
  Null? state;
  Null? zip;
  bool? isVerified;
  Null? resetPasswordToken;
  Null? resetPasswordExpires;
  String? role;
  int? rating;
  int? reliability;
  bool? topbadge;
  Null? paymentMethod;
  String? customerId;
  String? country;
  bool? blacklist;
  bool? active;
  String? createdAt;
  String? updatedAt;
  int? iV;
  String? stripeAccountId;
  int? totalJob;

  User(
      {this.bio,
        this.sId,
        this.name,
        this.email,
        this.address,
        this.apparment,
        this.city,
        this.state,
        this.zip,
        this.isVerified,
        this.resetPasswordToken,
        this.resetPasswordExpires,
        this.role,
        this.rating,
        this.reliability,
        this.topbadge,
        this.paymentMethod,
        this.customerId,
        this.country,
        this.blacklist,
        this.active,
        this.createdAt,
        this.updatedAt,
        this.iV,
        this.stripeAccountId,
        this.totalJob});

  User.fromJson(Map<String, dynamic> json) {
    bio = json['bio'];
    sId = json['_id'];
    name = json['name'];
    email = json['email'];
    address = json['address'];
    apparment = json['Apparment'];
    city = json['city'];
    state = json['state'];
    zip = json['zip'];
    isVerified = json['isVerified'];
    resetPasswordToken = json['resetPasswordToken'];
    resetPasswordExpires = json['resetPasswordExpires'];
    role = json['role'];
    rating = json['rating'];
    reliability = json['reliability'];
    topbadge = json['topbadge'];
    paymentMethod = json['paymentMethod'];
    customerId = json['customerId'];
    country = json['country'];
    blacklist = json['blacklist'];
    active = json['active'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    iV = json['__v'];
    stripeAccountId = json['stripeAccountId'];
    totalJob = json['total_job'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['bio'] = this.bio;
    data['_id'] = this.sId;
    data['name'] = this.name;
    data['email'] = this.email;
    data['address'] = this.address;
    data['Apparment'] = this.apparment;
    data['city'] = this.city;
    data['state'] = this.state;
    data['zip'] = this.zip;
    data['isVerified'] = this.isVerified;
    data['resetPasswordToken'] = this.resetPasswordToken;
    data['resetPasswordExpires'] = this.resetPasswordExpires;
    data['role'] = this.role;
    data['rating'] = this.rating;
    data['reliability'] = this.reliability;
    data['topbadge'] = this.topbadge;
    data['paymentMethod'] = this.paymentMethod;
    data['customerId'] = this.customerId;
    data['country'] = this.country;
    data['blacklist'] = this.blacklist;
    data['active'] = this.active;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['__v'] = this.iV;
    data['stripeAccountId'] = this.stripeAccountId;
    data['total_job'] = this.totalJob;
    return data;
  }
}
