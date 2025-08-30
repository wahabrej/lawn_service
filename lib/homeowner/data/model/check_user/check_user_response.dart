class CheckUserResponse {
  final bool authenticated;
  final User? user;

  CheckUserResponse({required this.authenticated, this.user});

  factory CheckUserResponse.fromJson(Map<String, dynamic> json) {
    return CheckUserResponse(
      authenticated: json['authenticated'] as bool,
      user: json['user'] != null ? User.fromJson(json['user'] as Map<String, dynamic>) : null,
    );
  }
}

class User {
  final String? id;
  final String? name;
  final String? email;
  final String? address;
  final String? apparment;
  final String? city;
  final String? state;
  final String? zip;
  final String? bio;
  final bool? isVerified;
  final String? resetPasswordToken;
  final String? resetPasswordExpires;
  final String? role;
  final double? rating;
  final int? reliability;
  final int? totalJob;
  final bool? topbadge;
  final String? avatar;
  final String? paymentMethod;
  final String? customerId;
  final String? stripeAccountId;
  final String? country;
  final bool? blacklist;
  final bool? active;
  final String? referredBy;
  final int? referralCount;
  final int? earnedServices;
  final String? referralCode;
  final String? createdAt;
  final String? updatedAt;
  final String? lawnphoto;

  User({
    this.id,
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
    this.lawnphoto,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['_id'] as String?,
      name: json['name'] as String?,
      email: json['email'] as String?,
      address: json['address'] as String?,
      apparment: json['Apparment'] as String?,
      city: json['city'] as String?,
      state: json['state'] as String?,
      zip: json['zip'] as String?,
      bio: json['bio'] as String?,
      isVerified: json['isVerified'] as bool?,
      resetPasswordToken: json['resetPasswordToken'] as String?,
      resetPasswordExpires: json['resetPasswordExpires'] as String?,
      role: json['role'] as String?,
      rating: (json['rating'] as num?)?.toDouble(),
      reliability: json['reliability'] as int?,
      totalJob: json['total_job'] as int?,
      topbadge: json['topbadge'] as bool?,
      avatar: json['avatar'] as String?,
      paymentMethod: json['paymentMethod'] as String?,
      customerId: json['customerId'] as String?,
      stripeAccountId: json['stripeAccountId'] as String?,
      country: json['country'] as String?,
      blacklist: json['blacklist'] as bool?,
      active: json['active'] as bool?,
      referredBy: json['referredBy'] as String?,
      referralCount: json['referralCount'] as int?,
      earnedServices: json['earnedServices'] as int?,
      referralCode: json['referralCode'] as String?,
      createdAt: json['createdAt'] as String?,
      updatedAt: json['updatedAt'] as String?,
      lawnphoto: json['lawnphoto'] as String?,
    );
  }
}