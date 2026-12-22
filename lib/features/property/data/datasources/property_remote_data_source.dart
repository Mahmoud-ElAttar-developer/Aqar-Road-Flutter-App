import '../../../../core/constants/api_constants.dart';
import '../../../../core/network/dio_client.dart';
import '../models/property_details_model.dart';

/// Fetches a single property from `GET /api/Properties/{id}`.
class PropertyRemoteDataSource {
  final DioClient _dioClient;

  PropertyRemoteDataSource(this._dioClient);

  Future<PropertyDetailsModel> getPropertyDetails(String id) async {
    final response = await _dioClient.get(
      '${ApiConstants.propertiesEndpoint}/$id',
    );

    final data = response.data;
    if (data is! Map) {
      throw const FormatException('Unexpected property response format.');
    }

    return PropertyDetailsModel.fromJson(Map<String, dynamic>.from(data));
  }
}
