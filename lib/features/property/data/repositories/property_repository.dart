import '../datasources/property_remote_data_source.dart';
import '../models/property_details_model.dart';

class PropertyRepository {
  final PropertyRemoteDataSource remoteDataSource;

  PropertyRepository({required this.remoteDataSource});

  Future<PropertyDetailsModel> getPropertyDetails(String id) {
    return remoteDataSource.getPropertyDetails(id);
  }
}
