class ImageUploadRulesModel {
  final int minImages;
  final int maxImages;
  final int maxImageSizeMb;
  final List<String> allowedFormats;

  const ImageUploadRulesModel({
    required this.minImages,
    required this.maxImages,
    required this.maxImageSizeMb,
    required this.allowedFormats,
  });

  factory ImageUploadRulesModel.fromJson(Map<String, dynamic> json) {
    return ImageUploadRulesModel(
      minImages: json['min_images'],
      maxImages: json['max_images'],
      maxImageSizeMb: json['max_image_size_mb'],
      allowedFormats: (json['allowed_formats'] as List)
          .map((e) => e.toString())
          .toList(),
    );
  }

  Map<String, dynamic> toJson() => {
    'min_images': minImages,
    'max_images': maxImages,
    'max_image_size_mb': maxImageSizeMb,
    'allowed_formats': allowedFormats,
  };
}
