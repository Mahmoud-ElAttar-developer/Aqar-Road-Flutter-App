import 'search_filters_model.dart';

class SearchRequestModel {
  final SearchFiltersModel filters;
  final int page;
  final int limit;

  const SearchRequestModel({
    required this.filters,
    this.page = 1,
    this.limit = 20,
  });

  Map<String, dynamic> toJson() => {
    ...filters.toJson(),
    'page': page,
    'limit': limit,
  };
}
