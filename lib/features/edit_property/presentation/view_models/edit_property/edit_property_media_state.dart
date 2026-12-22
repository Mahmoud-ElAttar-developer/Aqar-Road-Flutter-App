import 'package:image_picker/image_picker.dart';
import 'package:real_estate_app/features/add_property/data/models/image_upload_rules_model.dart';
import 'package:real_estate_app/features/add_property/data/models/uploaded_image_model.dart';
import 'package:real_estate_app/features/add_property/presentation/view_models/add_property_mock_data.dart';
import 'package:real_estate_app/features/edit_property/presentation/models/edit_property_server_image.dart';

class EditPropertyMediaState {
  const EditPropertyMediaState({
    this.serverImages = const [],
    this.removedServerImageIds = const {},
    this.localUploads = const [],
    this.videoLink = '',
    this.isPickingImages = false,
    this.isUploadingMedia = false,
    this.hasValidatedImageCount = false,
    this.selectionErrorMessage,
    this.validationErrorMessage,
    this.uploadErrorMessage,
  });

  static ImageUploadRulesModel get imageRules =>
      AddPropertyMockData.options.imageRules;
  static int get minimumImageCount => imageRules.minImages;
  static int get maximumImageCount => imageRules.maxImages;

  final List<EditPropertyServerImage> serverImages;
  final Set<String> removedServerImageIds;
  final List<UploadedImageModel> localUploads;
  final String videoLink;
  final bool isPickingImages;
  final bool isUploadingMedia;
  final bool hasValidatedImageCount;
  final String? selectionErrorMessage;
  final String? validationErrorMessage;
  final String? uploadErrorMessage;

  List<EditPropertyServerImage> get selectedServerImages => serverImages
      .where((image) => !removedServerImageIds.contains(image.id))
      .toList(growable: false);

  List<EditPropertyServerImage> get removedServerImages => serverImages
      .where((image) => removedServerImageIds.contains(image.id))
      .toList(growable: false);

  List<XFile> get localImages => List<XFile>.unmodifiable([
    for (final item in localUploads) XFile(item.localPath, name: item.fileName),
  ]);

  List<UploadedImageModel> get pendingUploads => localUploads
      .where(
        (image) =>
            image.uploadStatus == MediaUploadStatus.local ||
            image.uploadStatus == MediaUploadStatus.failed,
      )
      .toList(growable: false);

  List<UploadedImageModel> get failedUploads => localUploads
      .where((image) => image.uploadStatus == MediaUploadStatus.failed)
      .toList(growable: false);

  bool get hasPendingUploads => pendingUploads.isNotEmpty;
  bool get hasMediaChanges =>
      hasPendingUploads || removedServerImageIds.isNotEmpty;
  bool get hasFailedUploads => failedUploads.isNotEmpty;

  int get uploadedImagesCount => localUploads
      .where((image) => image.uploadStatus == MediaUploadStatus.uploaded)
      .length;

  int get selectedImageCount =>
      selectedServerImages.length + localUploads.length;

  EditPropertyMediaState copyWith({
    List<EditPropertyServerImage>? serverImages,
    Set<String>? removedServerImageIds,
    List<UploadedImageModel>? localUploads,
    String? videoLink,
    bool? isPickingImages,
    bool? isUploadingMedia,
    bool? hasValidatedImageCount,
    String? selectionErrorMessage,
    bool clearSelectionError = false,
    String? validationErrorMessage,
    bool clearValidationError = false,
    String? uploadErrorMessage,
    bool clearUploadError = false,
  }) {
    return EditPropertyMediaState(
      serverImages: serverImages ?? this.serverImages,
      removedServerImageIds:
          removedServerImageIds ?? this.removedServerImageIds,
      localUploads: localUploads ?? this.localUploads,
      videoLink: videoLink ?? this.videoLink,
      isPickingImages: isPickingImages ?? this.isPickingImages,
      isUploadingMedia: isUploadingMedia ?? this.isUploadingMedia,
      hasValidatedImageCount:
          hasValidatedImageCount ?? this.hasValidatedImageCount,
      selectionErrorMessage: clearSelectionError
          ? null
          : selectionErrorMessage ?? this.selectionErrorMessage,
      validationErrorMessage: clearValidationError
          ? null
          : validationErrorMessage ?? this.validationErrorMessage,
      uploadErrorMessage: clearUploadError
          ? null
          : uploadErrorMessage ?? this.uploadErrorMessage,
    );
  }
}
