import 'package:flutter/foundation.dart';
import '../../../domain/entities/single_service/service_entity.dart';
import '../../../domain/repositories/single_service/service_repository.dart';
import '../../datasources/remote/single_service/service_api.dart';

class ServiceRepositoryImpl implements ServiceRepository {
  final ServiceApi serviceApi;

  ServiceRepositoryImpl(this.serviceApi);

  @override
  Future<SingleServiceEntity?> getServiceById(String id) async {
    try {
      final serviceJson = await serviceApi.fetchServiceById(id);
      debugPrint("API RESPONSE REPOSITORY: $serviceJson");

      if (serviceJson == null || serviceJson['service'] == null) {
        return null;
      }

      final serviceData = serviceJson['service'];

      return SingleServiceEntity(
        id: serviceData['_id'],
        address: serviceData['address'],
        description: serviceData['description'],
        size: serviceData['size'],
        price: serviceData['price'],
        date: serviceData['date'],
        lawnCoverPhoto: serviceData['lawncoverphoto'],
        userId: serviceData['userId'],
        jobRequests: serviceData['jobrequests'],
        createdAt: serviceData['createdAt'],
        updatedAt: serviceData['updatedAt'],
        v: serviceData['__v'],
      );
    } catch (e) {
      debugPrint('Error in repository: $e');
      return null;
    }
  }
}
