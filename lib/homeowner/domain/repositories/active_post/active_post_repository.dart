import '../../entities/active_post/active_post_entity.dart';

abstract class ActivePostRepository {
  Future<ActivePostEntity> getAllActivePosts({int page, int limit});
}
