class TotalBalanceResponse {
  List<Wallet>? wallet;

  TotalBalanceResponse({this.wallet});

  TotalBalanceResponse.fromJson(Map<String, dynamic> json) {
    if (json['wallet'] != null) {
      wallet = <Wallet>[];
      json['wallet'].forEach((v) {
        wallet!.add(Wallet.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (this.wallet != null) {
      data['wallet'] = this.wallet!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Wallet {
  String? sId;
  String? userId;
  double? balance; // Changed from int? to double?
  int? iV;

  Wallet({this.sId, this.userId, this.balance, this.iV});

  Wallet.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    userId = json['userId'];
    balance = json['balance']?.toDouble(); // Convert to double if it's not an int
    iV = json['__v'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = this.sId;
    data['userId'] = this.userId;
    data['balance'] = this.balance;
    data['__v'] = this.iV;
    return data;
  }
}
