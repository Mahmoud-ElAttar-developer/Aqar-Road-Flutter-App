import '../../../../core/constants/api_constants.dart';
import '../../../../core/network/dio_client.dart';
import '../models/edit_property_details_model.dart';
import '../models/edit_property_type_option.dart';
import '../models/edit_property_update_request_model.dart';

class EditPropertyRemoteDataSource {
  EditPropertyRemoteDataSource(this._dioClient);

  final DioClient _dioClient;

  Future<EditPropertyDetailsModel> getPropertyDetails(String propertyId) async {
    final id = _requirePropertyId(propertyId);
    final response = await _dioClient.get(_propertyEndpoint(id));
    final data = response.data;
    if (data is! Map) {
      throw const FormatException('Unexpected property response format.');
    }

    return EditPropertyDetailsModel.fromJson(Map<String, dynamic>.from(data));
  }

  Future<List<EditPropertyTypeOption>> getActivePropertyTypes() async {
    final response = await _dioClient.get(
      ApiConstants.activePropertyTypesEndpoint,
    );
    final data = response.data;
    if (data is! List) {
      throw const FormatException('Unexpected property types response format.');
    }

    return [
      for (final item in data)
        if (item is Map)
          EditPropertyTypeOption.fromJson(Map<String, dynamic>.from(item))
        else
          throw const FormatException('Unexpected property type item format.'),
    ];
  }

  Future<void> updateProperty({
    required String propertyId,
    required EditPropertyUpdateRequestModel request,
  }) async {
    final id = _requirePropertyId(propertyId);
    await _dioClient.put(_propertyEndpoint(id), data: request.toJson());
  }

  Future<void> deletePropertyMedia({
    required String propertyId,
    required String mediaId,
  }) async {
    final id = _requirePropertyId(propertyId);
    final imageId = mediaId.trim();
    if (imageId.isEmpty) {
      throw ArgumentError.value(
        mediaId,
        'mediaId',
        'Media ID cannot be empty.',
      );
    }
    await _dioClient.delete(
      '${_propertyEndpoint(id)}/media/${Uri.encodeComponent(imageId)}',
    );
  }

  String _requirePropertyId(String propertyId) {
    final trimmed = propertyId.trim();
    if (trimmed.isEmpty) {
      throw ArgumentError.value(
        propertyId,
        'propertyId',
        'Property ID cannot be empty.',
      );
    }
    return trimmed;
  }

  String _propertyEndpoint(String propertyId) =>
      '${ApiConstants.propertiesEndpoint}/$propertyId';
}
