class PropertyMediaModel {
  final String id;
  final String type;
  final String url;
  final String contentType;
  final int sortOrder;
  final bool isPrimary;

  const PropertyMediaModel({
    required this.id,
    required this.type,
    required this.url,
    required this.contentType,
    required this.sortOrder,
    required this.isPrimary,
  });

  factory PropertyMediaModel.fromJson(Map<String, dynamic> json) {
    return PropertyMediaModel(
      id: json['id'] ?? '',
      type: json['type'] ?? '',
      url: json['url'] ?? '',
      contentType: json['contentType'] ?? '',
      sortOrder: json['sortOrder'] ?? 0,
      isPrimary: json['isPrimary'] ?? false,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'type': type,
    'url': url,
    'contentType': contentType,
    'sortOrder': sortOrder,
    'isPrimary': isPrimary,
  };
}
