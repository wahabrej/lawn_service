
import '../../entities/single_service/service_entity.dart';
import '../../repositories/single_service/service_repository.dart';

class GetServiceById {
  final ServiceRepository repository;

  GetServiceById(this.repository);

  Future<SingleServiceEntity?> execute(String id) {
    return repository.getServiceById(id);
  }
}
