class ActivePostEntity {
  final int? count;
  final List<ServiceEntity>? services;
  final PaginationEntity? pagination;

  ActivePostEntity({
    required this.count,
    required this.services,
    required this.pagination,
  });
}

class ServiceEntity {
  final String? id;
  final String? address;
  final String? description;
  final String? size;
  final int? price;
  final String? date;
  final String? lawnCoverPhoto;
  final String? userId;
  final List<dynamic>? jobRequests;
  final String? createdAt;
  final String? updatedAt;
  final int? v;

  ServiceEntity({
    required this.id,
    required this.address,
    required this.description,
    required this.size,
    required this.price,
    required this.date,
    required this.lawnCoverPhoto,
    required this.userId,
    required this.jobRequests,
    required this.createdAt,
    required this.updatedAt,
    required this.v,
  });
}

class PaginationEntity {
  final int? total;
  final int? page;
  final int? limit;
  final int? totalPages;

  PaginationEntity({
    required this.total,
    required this.page,
    required this.limit,
    required this.totalPages,
  });
}
