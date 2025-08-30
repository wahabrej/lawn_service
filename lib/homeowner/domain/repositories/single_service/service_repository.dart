import '../../entities/single_service/service_entity.dart';

abstract class ServiceRepository {
  Future<SingleServiceEntity?> getServiceById(String id);
}
