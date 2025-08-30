import '../../../domain/entities/active_post/active_post_entity.dart';

class ActivePostResponseModel extends ActivePostEntity {
  ActivePostResponseModel({
    int? count,
    List<ServiceModel>? services,
    PaginationModel? pagination,
  }) : super(count: count, services: services, pagination: pagination);

  factory ActivePostResponseModel.fromJson(Map<String, dynamic> json) {
    return ActivePostResponseModel(
      count: json['count'],
      services: (json['services'] as List?)
          ?.map((v) => ServiceModel.fromJson(v))
          .toList(),
      pagination: json['pagination'] != null
          ? PaginationModel.fromJson(json['pagination'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'count': count,
      'services': services?.map((v) => (v as ServiceModel).toJson()).toList(),
      'pagination': (pagination as PaginationModel?)?.toJson(),
    };
  }
}

class ServiceModel extends ServiceEntity {
  ServiceModel({
    String? id,
    String? address,
    String? description,
    String? size,
    int? price,
    String? date,
    String? lawnCoverPhoto,
    String? userId,
    List<dynamic>? jobRequests,
    String? createdAt,
    String? updatedAt,
    int? v,
  }) : super(
    id: id,
    address: address,
    description: description,
    size: size,
    price: price,
    date: date,
    lawnCoverPhoto: lawnCoverPhoto,
    userId: userId,
    jobRequests: jobRequests,
    createdAt: createdAt,
    updatedAt: updatedAt,
    v: v,
  );

  factory ServiceModel.fromJson(Map<String, dynamic> json) {
    return ServiceModel(
      id: json['_id'],
      address: json['address'],
      description: json['description'],
      size: json['size'],
      price: json['price'],
      date: json['date'],
      lawnCoverPhoto: json['lawncoverphoto'],
      userId: json['userId'],
      jobRequests: json['jobrequests'] ?? [],
      createdAt: json['createdAt'],
      updatedAt: json['updatedAt'],
      v: json['__v'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'address': address,
      'description': description,
      'size': size,
      'price': price,
      'date': date,
      'lawncoverphoto': lawnCoverPhoto,
      'userId': userId,
      'jobrequests': jobRequests,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
      '__v': v,
    };
  }
}

class PaginationModel extends PaginationEntity {
  PaginationModel({
    int? total,
    int? page,
    int? limit,
    int? totalPages,
  }) : super(total: total, page: page, limit: limit, totalPages: totalPages);

  factory PaginationModel.fromJson(Map<String, dynamic> json) {
    return PaginationModel(
      total: json['total'],
      page: json['page'],
      limit: json['limit'],
      totalPages: json['totalPages'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'total': total,
      'page': page,
      'limit': limit,
      'totalPages': totalPages,
    };
  }
}
