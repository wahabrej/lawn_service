import 'package:hive/hive.dart';
import '../../../model/home/home_model.dart';

class HomeLocalDataSource {
  final Box _box = Hive.box('userBox');

  Future<void> cacheHomeData(HomeModel model) async {
    await _box.put('homeData', model.toJson());
  }

  HomeModel? getCachedHomeData() {
    final data = _box.get('homeData');
    if (data != null) {
      return HomeModel.fromJson(Map<String, dynamic>.from(data));
    }
    return null;
  }
}
