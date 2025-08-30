class UpdateUserResponseModel {
  double? rating; // Changed from int? to double?
  double? reliability; // Changed from int? to double?
  int? totalJob; // Keep as int? if this is always an integer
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
  String? password;
  dynamic resetPasswordToken; // Changed to dynamic to handle null
  dynamic resetPasswordExpires; // Changed to dynamic to handle null
  String? role;
  dynamic paymentMethod; // Changed to dynamic to handle null
  String? customerId;
  String? country;
  bool? blacklist;
  bool? active;
  String? createdAt;
  String? updatedAt;
  int? iV; // Keep as int? if this is always an integer
  String? avatar;
  String? bio;

  UpdateUserResponseModel({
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
    this.password,
    this.resetPasswordToken,
    this.resetPasswordExpires,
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
  });

  UpdateUserResponseModel.fromJson(Map<String, dynamic> json) {
    rating = (json['rating'] as num?)?.toDouble(); // Safely cast to double
    reliability = (json['reliability'] as num?)?.toDouble(); // Safely cast to double
    totalJob = json['total_job'] as int?; // Keep as int if always an integer
    topbadge = json['topbadge'] as bool?;
    sId = json['_id'] as String?;
    name = json['name'] as String?;
    email = json['email'] as String?;
    address = json['address'] as String?;
    apparment = json['Apparment'] as String?;
    city = json['city'] as String?;
    state = json['state'] as String?;
    zip = json['zip'] as String?;
    isVerified = json['isVerified'] as bool?;
    password = json['password'] as String?;
    resetPasswordToken = json['resetPasswordToken'];
    resetPasswordExpires = json['resetPasswordExpires'];
    role = json['role'] as String?;
    paymentMethod = json['paymentMethod'];
    customerId = json['customerId'] as String?;
    country = json['country'] as String?;
    blacklist = json['blacklist'] as bool?;
    active = json['active'] as bool?;
    createdAt = json['createdAt'] as String?;
    updatedAt = json['updatedAt'] as String?;
    iV = json['__v'] as int?; // Keep as int if always an integer
    avatar = json['avatar'] as String?;
    bio = json['bio'] as String?;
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
    data['password'] = password;
    data['resetPasswordToken'] = resetPasswordToken;
    data['resetPasswordExpires'] = resetPasswordExpires;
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
    return data;
  }
}