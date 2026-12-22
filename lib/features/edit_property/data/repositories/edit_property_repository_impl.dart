import 'package:real_estate_app/features/add_property/data/models/property_media_model.dart';
import 'package:real_estate_app/features/add_property/data/repositories/add_property_repository.dart';
import 'package:real_estate_app/features/edit_property/data/datasources/edit_property_remote_data_source.dart';
import 'package:real_estate_app/features/edit_property/data/models/edit_property_details_model.dart';
import 'package:real_estate_app/features/edit_property/data/models/edit_property_update_request_model.dart';
import 'package:real_estate_app/features/edit_property/data/repositories/edit_property_repository.dart';
import 'package:real_estate_app/features/search/data/models/filter_option_model.dart';

class EditPropertyRepositoryImpl
    implements EditPropertyRepository, EditPropertyMediaRepository {
  const EditPropertyRepositoryImpl({
    required this._remoteDataSource,
    required this._addPropertyRepository,
  });

  final EditPropertyRemoteDataSource _remoteDataSource;
  final AddPropertyRepository _addPropertyRepository;

  @override
  Future<EditPropertyDetailsModel> getPropertyDetails(String propertyId) =>
      _remoteDataSource.getPropertyDetails(propertyId);

  @override
  Future<List<FilterOptionModel>> getActivePropertyTypes() =>
      _remoteDataSource.getActivePropertyTypes();

  @override
  Future<void> updateProperty({
    required String propertyId,
    required EditPropertyUpdateRequestModel request,
  }) => _remoteDataSource.updateProperty(
    propertyId: propertyId,
    request: request,
  );

  @override
  Future<List<PropertyMediaModel>> getPropertyMedia(String propertyId) =>
      _addPropertyRepository.getPropertyMedia(propertyId);

  @override
  Future<void> deletePropertyMedia({
    required String propertyId,
    required String mediaId,
  }) => _remoteDataSource.deletePropertyMedia(
    propertyId: propertyId,
    mediaId: mediaId,
  );

  @override
  Future<PropertyMediaModel> uploadPropertyMedia({
    required String propertyId,
    required String filePath,
    String? fileName,
  }) => _addPropertyRepository.uploadPropertyMedia(
    propertyId: propertyId,
    filePath: filePath,
    fileName: fileName,
  );
}
