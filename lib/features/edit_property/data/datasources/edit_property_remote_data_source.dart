import '../../../../core/constants/api_constants.dart';
import '../../../../core/network/dio_client.dart';
import '../models/edit_property_details_model.dart';
import '../models/edit_property_update_request_model.dart';

class EditPropertyRemoteDataSource {
  EditPropertyRemoteDataSource(this._dioClient);

  final DioClient _dioClient;

  Future<EditPropertyDetailsModel> getPropertyDetails(String propertyId) async {
    final response = await _dioClient.get(_propertyEndpoint(propertyId));
    final data = response.data;
    if (data is! Map) {
      throw const FormatException('Unexpected property response format.');
    }

    return EditPropertyDetailsModel.fromJson(Map<String, dynamic>.from(data));
  }

  Future<void> updateProperty({
    required String propertyId,
    required EditPropertyUpdateRequestModel request,
  }) async {
    await _dioClient.put(_propertyEndpoint(propertyId), data: request.toJson());
  }

  String _propertyEndpoint(String propertyId) =>
      '${ApiConstants.propertiesEndpoint}/$propertyId';
}
