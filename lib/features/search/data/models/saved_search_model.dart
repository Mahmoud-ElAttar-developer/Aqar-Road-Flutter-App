import 'search_filters_model.dart';

class SavedSearchModel {
  final String id;
  final SearchFiltersModel filters;

  const SavedSearchModel({required this.id, required this.filters});

  factory SavedSearchModel.fromJson(Map<String, dynamic> json) {
    return SavedSearchModel(
      id: json['id'].toString(),
      filters: SearchFiltersModel.fromJson(json['filters']),
    );
  }

  Map<String, dynamic> toJson() => {'id': id, 'filters': filters.toJson()};
}
