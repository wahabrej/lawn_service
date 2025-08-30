class SingleServiceAllReviewModel {
  List<Reviews>? reviews;
  int? totalReview;
  int? averageRating;

  SingleServiceAllReviewModel(
      {this.reviews, this.totalReview, this.averageRating});

  SingleServiceAllReviewModel.fromJson(Map<String, dynamic> json) {
    if (json['reviews'] != null) {
      reviews = <Reviews>[];
      json['reviews'].forEach((v) {
        reviews!.add(new Reviews.fromJson(v));
      });
    }
    totalReview = json['total_review'];
    averageRating = json['averageRating'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.reviews != null) {
      data['reviews'] = this.reviews!.map((v) => v.toJson()).toList();
    }
    data['total_review'] = this.totalReview;
    data['averageRating'] = this.averageRating;
    return data;
  }
}

class Reviews {
  String? sId;
  String? userId;
  WorkerId? workerId;
  String? appointmentId;
  String? serviceId;
  int? rating;
  String? comment;
  String? createdAt;
  String? updatedAt;
  int? iV;

  Reviews(
      {this.sId,
        this.userId,
        this.workerId,
        this.appointmentId,
        this.serviceId,
        this.rating,
        this.comment,
        this.createdAt,
        this.updatedAt,
        this.iV});

  Reviews.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    userId = json['userId'];
    workerId = json['workerId'] != null
        ? new WorkerId.fromJson(json['workerId'])
        : null;
    appointmentId = json['AppointmentId'];
    serviceId = json['serviceId'];
    rating = json['rating'];
    comment = json['comment'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    iV = json['__v'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['_id'] = this.sId;
    data['userId'] = this.userId;
    if (this.workerId != null) {
      data['workerId'] = this.workerId!.toJson();
    }
    data['AppointmentId'] = this.appointmentId;
    data['serviceId'] = this.serviceId;
    data['rating'] = this.rating;
    data['comment'] = this.comment;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['__v'] = this.iV;
    return data;
  }
}

class WorkerId {
  String? sId;
  String? name;
  String? email;
  String? avatar;

  WorkerId({this.sId, this.name, this.email, this.avatar});

  WorkerId.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    name = json['name'];
    email = json['email'];
    avatar = json['avatar'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['_id'] = this.sId;
    data['name'] = this.name;
    data['email'] = this.email;
    data['avatar'] = this.avatar;
    return data;
  }
}
