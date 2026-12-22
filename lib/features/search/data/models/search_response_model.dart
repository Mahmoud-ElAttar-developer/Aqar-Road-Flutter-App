import '../../../home/data/models/property_card_model.dart';

class SearchResponseModel {
  final List<PropertyCardModel> properties;
  final int page;
  final int limit;
  final int total;

  const SearchResponseModel({
    required this.properties,
    required this.page,
    required this.limit,
    required this.total,
  });

  factory SearchResponseModel.fromJson(Map<String, dynamic> json) {
    return SearchResponseModel(
      properties: (json['properties'] as List)
          .map((e) => PropertyCardModel.fromJson(e))
          .toList(),
      page: json['page'],
      limit: json['limit'],
      total: json['total'],
    );
  }

  Map<String, dynamic> toJson() => {
    'properties': properties.map((e) => e.toJson()).toList(),
    'page': page,
    'limit': limit,
    'total': total,
  };
}
