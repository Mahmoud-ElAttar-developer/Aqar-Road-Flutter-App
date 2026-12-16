import '../datasources/home_remote_data_source.dart';
import '../models/properties_response_model.dart';

/// Repository for loading home screen properties and categories.
class HomeRepository {
  final HomeRemoteDataSource remoteDataSource;

  HomeRepository({required this.remoteDataSource});

  Future<PropertiesResponseModel> getProperties({
    int page = 1,
    int pageSize = 50,
    String? propertyType,
  }) {
    return remoteDataSource.getProperties(
      page: page,
      pageSize: pageSize,
      propertyType: propertyType,
    );
  }
}
