class PostJobResponse {
  final String message;
  final Service service;

  PostJobResponse({
    required this.message,
    required this.service,
  });
}

class Service {
  final String address;
  final String description;
  final String size;
  final int price;
  final DateTime date;
  final String lawncoverphoto;
  final String userId;
  final String id;
  final List<dynamic> jobrequests;
  final DateTime createdAt;
  final DateTime updatedAt;
  final int v;

  Service({
    required this.address,
    required this.description,
    required this.size,
    required this.price,
    required this.date,
    required this.lawncoverphoto,
    required this.userId,
    required this.id,
    required this.jobrequests,
    required this.createdAt,
    required this.updatedAt,
    required this.v,
  });
}
