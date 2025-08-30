class RecentPayoutResponse {
  List<Data>? data;

  RecentPayoutResponse({this.data});

  factory RecentPayoutResponse.fromJson(Map<String, dynamic> json) {
    return RecentPayoutResponse(
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => Data.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (data != null) 'data': data!.map((v) => v.toJson()).toList(),
    };
  }
}

class Data {
  String? sId;
  String? fromUserId;
  String? toUserId;
  String? appointmentId;
  String? customerId;
  String? type;
  String? status;
  int? baseAmount;
  int? amount;
  int? platformFee;
  int? discountAmount;
  String? voucherCode;
  String? createdAt;
  String? updatedAt;
  int? iV;

  Data({
    this.sId,
    this.fromUserId,
    this.toUserId,
    this.appointmentId,
    this.customerId,
    this.type,
    this.status,
    this.baseAmount,
    this.amount,
    this.platformFee,
    this.discountAmount,
    this.voucherCode,
    this.createdAt,
    this.updatedAt,
    this.iV,
  });

  Data.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    fromUserId = json['fromUserId'];
    toUserId = json['toUserId'];
    appointmentId = json['appointmentId'];
    customerId = json['customerId'];
    type = json['type'];
    status = json['status'];
    baseAmount = (json['baseAmount'] as num?)?.toInt();
    amount = (json['amount'] as num?)?.toInt();
    platformFee = (json['platformFee'] as num?)?.toInt();
    discountAmount = (json['discountAmount'] as num?)?.toInt();
    voucherCode = json['voucherCode'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    iV = json['__v'];
  }


  Map<String, dynamic> toJson() {
    return {
      '_id': sId,
      'fromUserId': fromUserId,
      'toUserId': toUserId,
      'appointmentId': appointmentId,
      'customerId': customerId,
      'type': type,
      'status': status,
      'baseAmount': baseAmount,
      'amount': amount,
      'platformFee': platformFee,
      'discountAmount': discountAmount,
      'voucherCode': voucherCode,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
      '__v': iV,
    };
  }
}
