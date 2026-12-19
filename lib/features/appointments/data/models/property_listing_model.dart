class PropertyListingModel {
  final String status;
  final DateTime? publishedAtUtc;

  const PropertyListingModel({
    required this.status,
    required this.publishedAtUtc,
  });

  factory PropertyListingModel.fromJson(Map<String, dynamic> json) {
    return PropertyListingModel(
      status: json['status'] ?? '',
      publishedAtUtc: json['publishedAtUtc'] != null
          ? DateTime.parse(json['publishedAtUtc'])
          : null,
    );
  }

  Map<String, dynamic> toJson() => {
    'status': status,
    'publishedAtUtc': publishedAtUtc?.toIso8601String(),
  };
}
