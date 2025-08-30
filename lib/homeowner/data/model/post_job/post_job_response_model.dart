import '../../../domain/entities/post_job/post_job_response.dart';

class PostJobResponseModel extends PostJobResponse {
  PostJobResponseModel({
    required String message,
    required Service service,
  }) : super(
    message: message,
    service: service,
  );

  factory PostJobResponseModel.fromJson(Map<String, dynamic> json) {
    return PostJobResponseModel(
      message: json['message'],
      service: ServiceModel.fromJson(json['service']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'message': message,
      'service': (service as ServiceModel).toJson(),
    };
  }
}

class ServiceModel extends Service {
  ServiceModel({
    required String address,
    required String description,
    required String size,
    required int price,
    required DateTime date,
    required String lawncoverphoto,
    required String userId,
    required String id,
    required List<dynamic> jobrequests,
    required DateTime createdAt,
    required DateTime updatedAt,
    required int v,
  }) : super(
    address: address,
    description: description,
    size: size,
    price: price,
    date: date,
    lawncoverphoto: lawncoverphoto,
    userId: userId,
    id: id,
    jobrequests: jobrequests,
    createdAt: createdAt,
    updatedAt: updatedAt,
    v: v,
  );

  factory ServiceModel.fromJson(Map<String, dynamic> json) {
    return ServiceModel(
      address: json['address'],
      description: json['description'],
      size: json['size'],
      price: json['price'],
      date: DateTime.parse(json['date']),
      lawncoverphoto: json['lawncoverphoto'],
      userId: json['userId'],
      id: json['_id'],
      jobrequests: List<dynamic>.from(json['jobrequests'] ?? []),
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: DateTime.parse(json['updatedAt']),
      v: json['__v'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'address': address,
      'description': description,
      'size': size,
      'price': price,
      'date': date.toIso8601String(),
      'lawncoverphoto': lawncoverphoto,
      'userId': userId,
      '_id': id,
      'jobrequests': jobrequests,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
      '__v': v,
    };
  }
}
