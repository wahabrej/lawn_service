class PostJobRequest {
  final String address;
  final String description;
  final String size;
  final int price;
  final DateTime date;
  final String lawncoverphoto;
  final String userId;

  PostJobRequest({
    required this.address,
    required this.description,
    required this.size,
    required this.price,
    required this.date,
    required this.lawncoverphoto,
    required this.userId,
  });

  Map<String, dynamic> toJson() {
    return {
      'address': address,
      'description': description,
      'size': size,
      'price': price,
      'date': date.toIso8601String(),
      'lawncoverphoto': lawncoverphoto,
      'userId': userId,
    };
  }
}