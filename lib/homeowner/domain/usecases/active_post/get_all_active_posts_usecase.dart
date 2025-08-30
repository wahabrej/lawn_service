import '../../entities/active_post/active_post_entity.dart';
import '../../repositories/active_post/active_post_repository.dart';

class GetAllActivePostsUseCase {
  final ActivePostRepository repository;

  GetAllActivePostsUseCase(this.repository);

  Future<ActivePostEntity> call({int page = 1, int limit = 5}) {
    return repository.getAllActivePosts(page: page, limit: limit);
  }
}
