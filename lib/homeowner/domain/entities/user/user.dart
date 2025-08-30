class User {
  final String id;
  final String name;
  final String email;
  final String? address;
  final String? apartment;
  final String? city;
  final String? state;
  final String? zip;
  final bool isVerified;
  final String? resetPasswordToken;
  final String? resetPasswordExpires;
  final String role;
  final String? paymentMethod;
  final String? customerId;
  final String? country;
  final bool blacklist;
  final bool active;
  final DateTime createdAt;
  final DateTime updatedAt;

  User({
    required this.id,
    required this.name,
    required this.email,
    this.address,
    this.apartment,
    this.city,
    this.state,
    this.zip,
    required this.isVerified,
    this.resetPasswordToken,
    this.resetPasswordExpires,
    required this.role,
    this.paymentMethod,
    this.customerId,
    this.country,
    required this.blacklist,
    required this.active,
    required this.createdAt,
    required this.updatedAt,
  });
}
