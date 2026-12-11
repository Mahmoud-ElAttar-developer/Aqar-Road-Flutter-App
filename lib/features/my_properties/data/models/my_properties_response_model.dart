import 'my_property_model.dart';

class MyPropertiesResponseModel {
  final List<MyPropertyModel> properties;
  final int page;
  final int limit;
  final int total;

  const MyPropertiesResponseModel({
    required this.properties,
    required this.page,
    required this.limit,
    required this.total,
  });

  factory MyPropertiesResponseModel.fromJson(Map<String, dynamic> json) {
    return MyPropertiesResponseModel(
      properties: (json['properties'] as List)
          .map((e) => MyPropertyModel.fromJson(e))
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
