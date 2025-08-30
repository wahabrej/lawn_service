
import '../../../domain/entities/home/home_entity.dart';
import '../../../domain/repositories/home/home_repository.dart';
import '../../datasources/local/home/home_data.dart';
import '../../datasources/remote/home_remote_datasource.dart';

class HomeRepositoryImpl implements HomeRepository {
  final HomeRemoteDataSource remote;
  final HomeLocalDataSource local;

  HomeRepositoryImpl({required this.remote, required this.local});

  @override
  Future<HomeEntity> fetchHomeData() async {
    try {
      final remoteData = await remote.fetchHomeData();
      await local.cacheHomeData(remoteData);
      return remoteData;
    } catch (_) {
      final cached = local.getCachedHomeData();
      if (cached != null) return cached;
      rethrow;
    }
  }
}
