import '../../../../core/constants/api_constants.dart';
import '../../../../core/network/dio_client.dart';
import '../../../home/data/models/property_card_model.dart';

class SearchRemoteDataSource {
  final DioClient _dioClient;

  SearchRemoteDataSource(this._dioClient);

  Future<List<PropertyCardModel>> searchProperties({
    String? keyword,
    double? minPrice,
    double? maxPrice,
    String? city,
    String? propertyTypeId,
    String? purpose,
    String? sortBy,
    String? sortDirection,
    int page = 1,
    int pageSize = 20,
  }) async {
    final queryParameters = <String, dynamic>{
      'Page': page,
      'PageSize': pageSize,
      if (keyword != null && keyword.trim().isNotEmpty)
        'Keyword': keyword.trim(),
      if (minPrice != null) 'MinPrice': minPrice,
      if (maxPrice != null) 'MaxPrice': maxPrice,
      if (city != null && city.trim().isNotEmpty) 'City': city.trim(),
      if (propertyTypeId != null && propertyTypeId.trim().isNotEmpty)
        'PropertyTypeId': propertyTypeId.trim(),
      if (purpose != null && purpose.trim().isNotEmpty)
        'Purpose': purpose.trim(),
      if (sortBy != null && sortBy.trim().isNotEmpty) 'SortBy': sortBy.trim(),
      if (sortDirection != null && sortDirection.trim().isNotEmpty)
        'SortDirection': sortDirection.trim(),
    };

    final response = await _dioClient.get(
      ApiConstants.propertiesEndpoint,
      queryParameters: queryParameters,
    );

    final data = response.data;
    if (data is! Map<String, dynamic>) {
      throw const FormatException('Unexpected search response format.');
    }

    final rawList =
        (data['items'] ?? data['properties'] ?? data['data'] ?? [])
            as List<dynamic>;

    return rawList
        .whereType<Map<String, dynamic>>()
        .map((json) => PropertyCardModel.fromJson(json))
        .toList();
  }

  Future<List<Map<String, String>>> getActivePropertyTypes() async {
    final response = await _dioClient.get('/api/PropertyTypes/active');
    final data = response.data;
    if (data is! List) return [];

    return data
        .whereType<Map<String, dynamic>>()
        .map(
          (item) => {
            'id': item['id']?.toString() ?? '',
            'name': item['name']?.toString() ?? '',
          },
        )
        .where((e) => e['id']!.isNotEmpty && e['name']!.isNotEmpty)
        .toList();
  }
}
