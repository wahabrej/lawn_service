class RefundRequestResponse {
  String? message;
  Refund? refund;

  RefundRequestResponse({this.message, this.refund});

  RefundRequestResponse.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    refund =
    json['refund'] != null ? new Refund.fromJson(json['refund']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['message'] = this.message;
    if (this.refund != null) {
      data['refund'] = this.refund!.toJson();
    }
    return data;
  }
}

class Refund {
  String? appointmentId;
  String? userId;
  String? workerId;
  String? reason;
  String? issueImage;
  String? status;
  int? price;
  String? sId;
  String? createdAt;
  int? iV;

  Refund(
      {this.appointmentId,
        this.userId,
        this.workerId,
        this.reason,
        this.issueImage,
        this.status,
        this.price,
        this.sId,
        this.createdAt,
        this.iV});

  Refund.fromJson(Map<String, dynamic> json) {
    appointmentId = json['appointmentId'];
    userId = json['userId'];
    workerId = json['workerId'];
    reason = json['reason'];
    issueImage = json['issueImage'];
    status = json['status'];
    price = json['price'];
    sId = json['_id'];
    createdAt = json['createdAt'];
    iV = json['__v'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['appointmentId'] = this.appointmentId;
    data['userId'] = this.userId;
    data['workerId'] = this.workerId;
    data['reason'] = this.reason;
    data['issueImage'] = this.issueImage;
    data['status'] = this.status;
    data['price'] = this.price;
    data['_id'] = this.sId;
    data['createdAt'] = this.createdAt;
    data['__v'] = this.iV;
    return data;
  }
}
