import '../../model/home/home_model.dart';

class HomeRemoteDataSource {
  Future<HomeModel> fetchHomeData() async {
    await Future.delayed(const Duration(seconds: 1)); // Simulate API delay

    // Normally this would be an API call via http or dio
    return HomeModel(title: 'Remote Title', message: 'Remote Message');
  }
}
