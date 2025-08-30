class StripeConnectResponse {
  String? url;

  StripeConnectResponse({this.url});

  StripeConnectResponse.fromJson(Map<String, dynamic> json) {
    url = json['url'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['url'] = this.url;
    return data;
  }
}
