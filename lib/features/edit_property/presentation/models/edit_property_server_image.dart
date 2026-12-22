import 'package:real_estate_app/features/add_property/data/models/property_media_model.dart';

class EditPropertyServerImage {
  const EditPropertyServerImage({
    required this.id,
    required this.url,
    this.sortOrder = 0,
    this.isPrimary = false,
  });

  factory EditPropertyServerImage.fromMediaModel(PropertyMediaModel media) {
    return EditPropertyServerImage(
      id: media.id,
      url: media.url,
      sortOrder: media.sortOrder,
      isPrimary: media.isPrimary,
    );
  }

  final String id;
  final String url;
  final int sortOrder;
  final bool isPrimary;
}
