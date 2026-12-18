import '../datasources/add_property_remote_data_source.dart';
import '../models/property_media_model.dart';

class AddPropertyRepository {
  final AddPropertyRemoteDataSource remoteDataSource;

  AddPropertyRepository({required this.remoteDataSource});

  Future<PropertyMediaModel> uploadPropertyMedia({
    required String propertyId,
    required String filePath,
    String? fileName,
  }) {
    return remoteDataSource.uploadPropertyMedia(
      propertyId: propertyId,
      filePath: filePath,
      fileName: fileName,
    );
  }

  Future<List<PropertyMediaModel>> getPropertyMedia(String propertyId) {
    return remoteDataSource.getPropertyMedia(propertyId);
  }
}
