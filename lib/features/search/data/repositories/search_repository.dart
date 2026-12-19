import 'package:real_estate_app/features/search/data/datasources/search_remote_data_source.dart';

import '../../../home/data/models/property_card_model.dart';

class SearchRepository {
  final SearchRemoteDataSource remoteDataSource;

  SearchRepository({required this.remoteDataSource});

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
  }) {
    return remoteDataSource.searchProperties(
      keyword: keyword,
      minPrice: minPrice,
      maxPrice: maxPrice,
      city: city,
      propertyTypeId: propertyTypeId,
      purpose: purpose,
      sortBy: sortBy,
      sortDirection: sortDirection,
      page: page,
      pageSize: pageSize,
    );
  }

  Future<List<Map<String, String>>> getActivePropertyTypes() {
    return remoteDataSource.getActivePropertyTypes();
  }
}
