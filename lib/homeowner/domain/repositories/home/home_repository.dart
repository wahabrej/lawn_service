import '../../entities/home/home_entity.dart';

abstract class HomeRepository {
  Future<HomeEntity> fetchHomeData();
}
