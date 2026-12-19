/// Represents a property media item returned by the Properties Media API (`PropertyMediaDto`).
class PropertyMediaModel {
  final String id;
  final String type;
  final String url;
  final String? contentType;
  final int sortOrder;
  final bool isPrimary;

  const PropertyMediaModel({
    required this.id,
    required this.type,
    required this.url,
    this.contentType,
    this.sortOrder = 0,
    this.isPrimary = false,
  });

  factory PropertyMediaModel.fromJson(Map<String, dynamic> json) {
    final id = json['id'];
    final url = json['url'];
    if (id is! String ||
        id.trim().isEmpty ||
        url is! String ||
        url.trim().isEmpty) {
      throw const FormatException('Invalid property media response.');
    }

    final rawSortOrder = json['sortOrder'];
    final parsedSortOrder = rawSortOrder is num
        ? rawSortOrder.toInt()
        : int.tryParse(rawSortOrder?.toString() ?? '') ?? 0;

    return PropertyMediaModel(
      id: id.trim(),
      type: (json['type'] ?? 'Image').toString(),
      url: url.trim(),
      contentType: json['contentType']?.toString(),
      sortOrder: parsedSortOrder,
      isPrimary: (json['isPrimary'] as bool?) ?? false,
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
