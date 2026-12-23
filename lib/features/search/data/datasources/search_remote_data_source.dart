import 'package:dio/dio.dart';

import '../../../../core/constants/api_constants.dart';
import '../../../../core/network/dio_client.dart';
import '../../../home/data/models/properties_response_model.dart';
import '../../../home/data/models/property_category_model.dart';
import '../models/search_properties_query.dart';

class SearchRemoteDataSource {
  final DioClient _dioClient;

  SearchRemoteDataSource(this._dioClient);

  Future<PropertiesResponseModel> searchPropertiesPaginated(
    SearchPropertiesQuery query, {
    CancelToken? cancelToken,
  }) async {
    final response = await _dioClient.get(
      ApiConstants.propertiesEndpoint,
      queryParameters: query.toQueryParameters(),
      cancelToken: cancelToken,
    );

    final data = response.data;
    if (data is! Map || data['items'] is! List) {
      throw const FormatException('Unexpected search response format.');
    }

    return PropertiesResponseModel.fromJson(Map<String, dynamic>.from(data));
  }

  Future<List<PropertyCategoryModel>> getActivePropertyTypeOptions({
    CancelToken? cancelToken,
  }) async {
    final response = await _dioClient.get(
      ApiConstants.activePropertyTypesEndpoint,
      cancelToken: cancelToken,
    );

    final data = response.data;
    if (data is! List) {
      throw const FormatException('Unexpected property types response format.');
    }

    final types = <PropertyCategoryModel>[];
    for (final item in data.whereType<Map>()) {
      final id = item['id']?.toString().trim() ?? '';
      final name = item['name']?.toString().trim() ?? '';
      if (id.isNotEmpty && name.isNotEmpty) {
        types.add(PropertyCategoryModel(id: id, rawType: name, count: 0));
      }
    }
    return types;
  }
}
