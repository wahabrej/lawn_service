class AllPromoCodeModel {
  String? message;
  List<Promocodes>? promocodes;

  AllPromoCodeModel({this.message, this.promocodes});

  AllPromoCodeModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    if (json['promocodes'] != null) {
      promocodes = <Promocodes>[];
      json['promocodes'].forEach((v) {
        promocodes!.add(new Promocodes.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['message'] = this.message;
    if (this.promocodes != null) {
      data['promocodes'] = this.promocodes!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Promocodes {
  String? sId;
  String? code;
  String? discountType;
  int? discount;
  String? expiryDate;
  bool? isFirstJobOnly;
  bool? isActive;
  int? usageCount;
  String? title;
  String? description;
  String? createdAt;
  String? updatedAt;
  int? iV;

  Promocodes(
      {this.sId,
        this.code,
        this.discountType,
        this.discount,
        this.expiryDate,
        this.isFirstJobOnly,
        this.isActive,
        this.usageCount,
        this.title,
        this.description,
        this.createdAt,
        this.updatedAt,
        this.iV});

  Promocodes.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    code = json['code'];
    discountType = json['discountType'];
    discount = json['discount'];
    expiryDate = json['expiryDate'];
    isFirstJobOnly = json['isFirstJobOnly'];
    isActive = json['isActive'];
    usageCount = json['usageCount'];
    title = json['title'];
    description = json['description'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    iV = json['__v'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['_id'] = this.sId;
    data['code'] = this.code;
    data['discountType'] = this.discountType;
    data['discount'] = this.discount;
    data['expiryDate'] = this.expiryDate;
    data['isFirstJobOnly'] = this.isFirstJobOnly;
    data['isActive'] = this.isActive;
    data['usageCount'] = this.usageCount;
    data['title'] = this.title;
    data['description'] = this.description;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['__v'] = this.iV;
    return data;
  }
}
