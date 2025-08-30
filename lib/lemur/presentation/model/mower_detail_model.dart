class MowerDetailModel {
  bool? success;
  Data? data;

  MowerDetailModel({this.success, this.data});

  MowerDetailModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['success'] = this.success;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  String? sId;
  String? name;
  String? email;
  String? address;
  Null? city;
  Null? bio;
  int? rating;
  String? avatar;
  String? lawnphoto;

  Data(
      {this.sId,
        this.name,
        this.email,
        this.address,
        this.city,
        this.bio,
        this.rating,
        this.avatar,
        this.lawnphoto});

  Data.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    name = json['name'];
    email = json['email'];
    address = json['address'];
    city = json['city'];
    bio = json['bio'];
    rating = json['rating'];
    avatar = json['avatar'];
    lawnphoto = json['lawnphoto'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['_id'] = this.sId;
    data['name'] = this.name;
    data['email'] = this.email;
    data['address'] = this.address;
    data['city'] = this.city;
    data['bio'] = this.bio;
    data['rating'] = this.rating;
    data['avatar'] = this.avatar;
    data['lawnphoto'] = this.lawnphoto;
    return data;
  }
}
