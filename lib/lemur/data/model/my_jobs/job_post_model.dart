import '../../../domain/entities/my_jobs/job_post.dart';

class JobPostModel extends JobPost {
  JobPostModel({
    required String jobId,
    required String address,
    required String date,
    required String time,
    required String description,
    required double price,
    required String image,
  }) : super(
    jobId: jobId,
    address: address,
    date: date,
    time: time,
    description: description,
    price: price,
    image: image,
  );

  factory JobPostModel.fromJson(Map<String, dynamic> json) {
    return JobPostModel(
      jobId: json['jobId'],
      address: json['address'],
      date: json['date'],
      time: json['time'],
      description: json['description'],
      price: (json['price'] as num).toDouble(),
      image: json['image'],
    );
  }

  Map<String, dynamic> toJson() => {
    'jobId': jobId,
    'address': address,
    'date': date,
    'time': time,
    'description': description,
    'price': price,
    'image': image,
  };
}
