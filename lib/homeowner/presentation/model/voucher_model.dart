class VoucherModel {
  bool? success;
  double? discountAmount;
  double? discountedPrice;
  String? voucher;

  VoucherModel(
      {this.success, this.discountAmount, this.discountedPrice, this.voucher});

  VoucherModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    discountAmount = json['discountAmount'];
    discountedPrice = json['discountedPrice'];
    voucher = json['voucher'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['success'] = this.success;
    data['discountAmount'] = this.discountAmount;
    data['discountedPrice'] = this.discountedPrice;
    data['voucher'] = this.voucher;
    return data;
  }
}
