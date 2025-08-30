import '../../../domain/entities/active_post/active_post_entity.dart';
import '../../../domain/repositories/active_post/active_post_repository.dart';
import '../../datasources/remote/active_post/active_post_remote_data_source.dart';

class ActivePostRepositoryImpl implements ActivePostRepository {
  final ActivePostRemoteDataSource remoteDataSource;

  ActivePostRepositoryImpl(this.remoteDataSource);

  @override
  Future<ActivePostEntity> getAllActivePosts({int page = 1, int limit = 5}) {
    return remoteDataSource.getAllActivePosts(page: page, limit: limit);
  }
}
