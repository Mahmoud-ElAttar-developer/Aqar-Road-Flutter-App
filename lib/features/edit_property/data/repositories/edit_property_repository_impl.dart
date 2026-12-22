import 'package:real_estate_app/features/add_property/data/repositories/add_property_repository.dart';
import 'package:real_estate_app/features/edit_property/data/datasources/edit_property_remote_data_source.dart';
import 'package:real_estate_app/features/edit_property/data/models/edit_property_details_model.dart';
import 'package:real_estate_app/features/edit_property/data/models/edit_property_update_request_model.dart';
import 'package:real_estate_app/features/edit_property/data/repositories/edit_property_repository.dart';
import 'package:real_estate_app/features/search/data/models/filter_option_model.dart';

class EditPropertyRepositoryImpl implements EditPropertyRepository {
  const EditPropertyRepositoryImpl({
    required EditPropertyRemoteDataSource remoteDataSource,
    required AddPropertyRepository addPropertyRepository,
  }) : _remoteDataSource = remoteDataSource,
       _addPropertyRepository = addPropertyRepository;

  final EditPropertyRemoteDataSource _remoteDataSource;
  final AddPropertyRepository _addPropertyRepository;

  @override
  Future<EditPropertyDetailsModel> getPropertyDetails(String propertyId) =>
      _remoteDataSource.getPropertyDetails(propertyId);

  @override
  Future<List<FilterOptionModel>> getActivePropertyTypes() =>
      _addPropertyRepository.getActivePropertyTypes();

  @override
  Future<void> updateProperty({
    required String propertyId,
    required EditPropertyUpdateRequestModel request,
  }) => _remoteDataSource.updateProperty(
    propertyId: propertyId,
    request: request,
  );
}
