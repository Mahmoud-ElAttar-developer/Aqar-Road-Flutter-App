import 'package:dio/dio.dart';

import '../../../home/data/models/properties_response_model.dart';
import '../../../home/data/models/property_category_model.dart';
import '../datasources/search_remote_data_source.dart';
import '../models/search_properties_query.dart';

class SearchRepository {
  final SearchRemoteDataSource remoteDataSource;

  SearchRepository({required this.remoteDataSource});

  Future<PropertiesResponseModel> searchPropertiesPaginated(
    SearchPropertiesQuery query, {
    CancelToken? cancelToken,
  }) => remoteDataSource.searchPropertiesPaginated(
    query,
    cancelToken: cancelToken,
  );

  Future<List<PropertyCategoryModel>> getActivePropertyTypeOptions({
    CancelToken? cancelToken,
  }) => remoteDataSource.getActivePropertyTypeOptions(cancelToken: cancelToken);
}
