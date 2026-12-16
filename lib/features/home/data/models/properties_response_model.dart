import 'property_card_model.dart';

/// Paginated response returned by `GET /api/Properties`.
class PropertiesResponseModel {
  final List<PropertyCardModel> items;
  final int page;
  final int pageSize;
  final int totalCount;
  final int totalPages;

  const PropertiesResponseModel({
    required this.items,
    required this.page,
    required this.pageSize,
    required this.totalCount,
    required this.totalPages,
  });

  factory PropertiesResponseModel.fromJson(Map<String, dynamic> json) {
    final rawItems = json['items'] as List<dynamic>? ?? const [];
    return PropertiesResponseModel(
      items: rawItems
          .whereType<Map>()
          .map((e) => PropertyCardModel.fromJson(Map<String, dynamic>.from(e)))
          .toList(),
      page: (json['page'] as num?)?.toInt() ?? 1,
      pageSize: (json['pageSize'] as num?)?.toInt() ?? rawItems.length,
      totalCount: (json['totalCount'] as num?)?.toInt() ?? rawItems.length,
      totalPages: (json['totalPages'] as num?)?.toInt() ?? 1,
    );
  }

  Map<String, dynamic> toJson() => {
    'items': items.map((e) => e.toJson()).toList(),
    'page': page,
    'pageSize': pageSize,
    'totalCount': totalCount,
    'totalPages': totalPages,
  };
}
