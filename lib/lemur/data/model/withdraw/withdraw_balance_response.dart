class WithdrawBalanceResponse {
  String? message;
  String? transferId;

  WithdrawBalanceResponse({this.message, this.transferId});

  WithdrawBalanceResponse.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    transferId = json['transferId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['message'] = this.message;
    data['transferId'] = this.transferId;
    return data;
  }
}
