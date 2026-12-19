class PropertyClassificationModel {
  final String propertyTypeId;
  final String propertyTypeName;
  final bool isResidential;
  final String purpose;

  const PropertyClassificationModel({
    required this.propertyTypeId,
    required this.propertyTypeName,
    required this.isResidential,
    required this.purpose,
  });

  factory PropertyClassificationModel.fromJson(Map<String, dynamic> json) {
    return PropertyClassificationModel(
      propertyTypeId: json['propertyTypeId'] ?? '',
      propertyTypeName: json['propertyTypeName'] ?? '',
      isResidential: json['isResidential'] ?? false,
      purpose: json['purpose'] ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
    'propertyTypeId': propertyTypeId,
    'propertyTypeName': propertyTypeName,
    'isResidential': isResidential,
    'purpose': purpose,
  };
}
