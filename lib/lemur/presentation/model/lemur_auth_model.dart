class LemurAuthModel {
  String? message;
  User? user;
  String? token;

  LemurAuthModel({this.message, this.user, this.token});

  LemurAuthModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    user = json['user'] != null ? User.fromJson(json['user']) : null;
    token = json['token'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['message'] = message;
    if (user != null) {
      data['user'] = user!.toJson();
    }
    data['token'] = token;
    return data;
  }
}

class User {
  String? sId;
  String? name;
  String? email;
  String? address;
  String? apartment;
  String? city;
  String? state;
  String? zip;
  String? bio;
  bool? isVerified;
  String? resetPasswordToken;
  String? resetPasswordExpires;
  String? role;
  int? rating;
  int? reliability;
  int? totalJob;
  bool? topbadge;
  String? paymentMethod;
  String? customerId;
  String? stripeAccountId;
  String? country;
  bool? blacklist;
  bool? active;
  String? createdAt;
  String? updatedAt;
  int? iV;
  String? avatar;

  User({
    this.sId,
    this.name,
    this.email,
    this.address,
    this.apartment,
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
    this.paymentMethod,
    this.customerId,
    this.stripeAccountId,
    this.country,
    this.blacklist,
    this.active,
    this.createdAt,
    this.updatedAt,
    this.iV,
    this.avatar,
  });

  User.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    name = json['name'];
    email = json['email'];
    address = json['address'];
    apartment = json['apartment'];
    city = json['city'];
    state = json['state'];
    zip = json['zip'];
    bio = json['bio'];
    isVerified = json['isVerified'];
    resetPasswordToken = json['resetPasswordToken'];
    resetPasswordExpires = json['resetPasswordExpires'];
    role = json['role'];
    // Handle double to int conversion
    rating = (json['rating'] is double) ? (json['rating'] as double).toInt() : json['rating'];
    reliability = (json['reliability'] is double) ? (json['reliability'] as double).toInt() : json['reliability'];
    totalJob = (json['total_job'] is double) ? (json['total_job'] as double).toInt() : json['total_job'];
    topbadge = json['topbadge'];
    paymentMethod = json['paymentMethod'];
    customerId = json['customerId'];
    stripeAccountId = json['stripeAccountId'];
    country = json['country'];
    blacklist = json['blacklist'];
    active = json['active'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    // Handle double to int conversion for __v
    iV = (json['__v'] is double) ? (json['__v'] as double).toInt() : json['__v'];
    avatar = json['avatar'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    data['name'] = name;
    data['email'] = email;
    data['address'] = address;
    data['apartment'] = apartment;
    data['city'] = city;
    data['state'] = state;
    data['zip'] = zip;
    data['bio'] = bio;
    data['isVerified'] = isVerified;
    data['resetPasswordToken'] = resetPasswordToken;
    data['resetPasswordExpires'] = resetPasswordExpires;
    data['role'] = role;
    data['rating'] = rating;
    data['reliability'] = reliability;
    data['total_job'] = totalJob;
    data['topbadge'] = topbadge;
    data['paymentMethod'] = paymentMethod;
    data['customerId'] = customerId;
    data['stripeAccountId'] = stripeAccountId;
    data['country'] = country;
    data['blacklist'] = blacklist;
    data['active'] = active;
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    data['__v'] = iV;
    data['avatar'] = avatar;
    return data;
  }
}