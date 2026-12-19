import 'package:real_estate_app/features/add_property/data/datasources/add_property_remote_data_source.dart';
import 'package:real_estate_app/features/add_property/data/models/add_property_request_model.dart';
import 'package:real_estate_app/features/add_property/data/models/add_property_response_model.dart';
import 'package:real_estate_app/features/add_property/data/models/property_media_model.dart';
import 'package:real_estate_app/features/add_property/data/repositories/add_property_repository.dart';
import 'package:real_estate_app/features/search/data/models/filter_option_model.dart';

class AddPropertyRepositoryImpl implements AddPropertyRepository {
  final AddPropertyRemoteDataSource remoteDataSource;

  AddPropertyRepositoryImpl(this.remoteDataSource);

  @override
  Future<AddPropertyResponseModel> createProperty(
    AddPropertyRequestModel request,
  ) {
    return remoteDataSource.createProperty(request);
  }

  @override
  Future<List<FilterOptionModel>> getActivePropertyTypes() {
    return remoteDataSource.getActivePropertyTypes();
  }

  @override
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

  @override
  Future<List<PropertyMediaModel>> getPropertyMedia(String propertyId) {
    return remoteDataSource.getPropertyMedia(propertyId);
  }

  @override
  Future<String> getPropertyPublicationState(String propertyId) {
    return remoteDataSource.getPropertyPublicationState(propertyId);
  }

  @override
  Future<void> updatePropertyStatus({
    required String propertyId,
    required String targetStatus,
    String? reason,
  }) {
    return remoteDataSource.updatePropertyStatus(
      propertyId: propertyId,
      targetStatus: targetStatus,
      reason: reason,
    );
  }
}
