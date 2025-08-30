class FavouriteLemurResponseModel {
  int? count;
  List<Favorites>? favorites;

  FavouriteLemurResponseModel({this.count, this.favorites});

  FavouriteLemurResponseModel.fromJson(Map<String, dynamic> json) {
    count = json['count'];
    if (json['favorites'] != null) {
      favorites = <Favorites>[];
      json['favorites'].forEach((v) {
        favorites!.add(new Favorites.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['count'] = this.count;
    if (this.favorites != null) {
      data['favorites'] = this.favorites!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Favorites {
  String? sId;
  Worker? worker;
  String? createdAt;

  Favorites({this.sId, this.worker, this.createdAt});

  Favorites.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    worker =
    json['worker'] != null ? new Worker.fromJson(json['worker']) : null;
    createdAt = json['createdAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['_id'] = this.sId;
    if (this.worker != null) {
      data['worker'] = this.worker!.toJson();
    }
    data['createdAt'] = this.createdAt;
    return data;
  }
}

class Worker {
  int? rating;
  String? sId;
  String? name;
  String? role;
  String? avatar;

  Worker({this.rating, this.sId, this.name, this.role, this.avatar});

  Worker.fromJson(Map<String, dynamic> json) {
    rating = json['rating'];
    sId = json['_id'];
    name = json['name'];
    role = json['role'];
    avatar = json['avatar'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['rating'] = this.rating;
    data['_id'] = this.sId;
    data['name'] = this.name;
    data['role'] = this.role;
    data['avatar'] = this.avatar;
    return data;
  }
}
