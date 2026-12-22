import 'package:image_picker/image_picker.dart';
import 'package:real_estate_app/features/edit_property/presentation/models/edit_property_server_image.dart';

class EditPropertyMediaState {
  const EditPropertyMediaState({
    this.serverImages = const [],
    this.removedServerImageIds = const {},
    this.localImages = const [],
    this.isPickingImages = false,
    this.hasValidatedImageCount = false,
    this.selectionErrorMessage,
    this.validationErrorMessage,
  });

  static const minimumImageCount = 5;
  static const maximumImageCount = 20;

  final List<EditPropertyServerImage> serverImages;
  final Set<String> removedServerImageIds;
  final List<XFile> localImages;
  final bool isPickingImages;
  final bool hasValidatedImageCount;
  final String? selectionErrorMessage;
  final String? validationErrorMessage;

  List<EditPropertyServerImage> get selectedServerImages => serverImages
      .where((image) => !removedServerImageIds.contains(image.id))
      .toList(growable: false);

  List<EditPropertyServerImage> get removedServerImages => serverImages
      .where((image) => removedServerImageIds.contains(image.id))
      .toList(growable: false);

  int get selectedImageCount =>
      selectedServerImages.length + localImages.length;

  EditPropertyMediaState copyWith({
    List<EditPropertyServerImage>? serverImages,
    Set<String>? removedServerImageIds,
    List<XFile>? localImages,
    bool? isPickingImages,
    bool? hasValidatedImageCount,
    String? selectionErrorMessage,
    bool clearSelectionError = false,
    String? validationErrorMessage,
    bool clearValidationError = false,
  }) {
    return EditPropertyMediaState(
      serverImages: serverImages ?? this.serverImages,
      removedServerImageIds:
          removedServerImageIds ?? this.removedServerImageIds,
      localImages: localImages ?? this.localImages,
      isPickingImages: isPickingImages ?? this.isPickingImages,
      hasValidatedImageCount:
          hasValidatedImageCount ?? this.hasValidatedImageCount,
      selectionErrorMessage: clearSelectionError
          ? null
          : selectionErrorMessage ?? this.selectionErrorMessage,
      validationErrorMessage: clearValidationError
          ? null
          : validationErrorMessage ?? this.validationErrorMessage,
    );
  }
}
