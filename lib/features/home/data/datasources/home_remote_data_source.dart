import '../../../../core/constants/api_constants.dart';
import '../../../../core/network/dio_client.dart';
import '../models/properties_response_model.dart';

/// Fetches properties from the remote `/api/Properties` endpoint.
class HomeRemoteDataSource {
  final DioClient _dioClient;

  HomeRemoteDataSource(this._dioClient);

  Future<PropertiesResponseModel> getProperties({
    int page = 1,
    int pageSize = 50,
    String? propertyType,
  }) async {
    final queryParameters = <String, dynamic>{
      'page': page,
      'pageSize': pageSize,
      if (propertyType != null && propertyType.trim().isNotEmpty)
        'propertyType': propertyType.trim(),
    };

    final response = await _dioClient.get(
      ApiConstants.propertiesEndpoint,
      queryParameters: queryParameters,
    );

    final data = response.data;
    if (data is! Map) {
      throw const FormatException('Unexpected properties response format.');
    }

    return PropertiesResponseModel.fromJson(Map<String, dynamic>.from(data));
  }
}
