import 'package:real_estate_app/features/add_property/data/models/image_upload_rules_model.dart';
import 'package:real_estate_app/features/add_property/data/models/uploaded_image_model.dart';
import 'package:real_estate_app/features/add_property/presentation/view_models/add_property_mock_data.dart';

class PropertyMediaState {
  const PropertyMediaState({
    this.images = const [],
    this.videoUrl = '',
    this.mediaErrorMessage,
    this.isUploadingMedia = false,
    this.mediaUploadError,
  });
  final List<UploadedImageModel> images;
  final String videoUrl;
  final String? mediaErrorMessage;
  final bool isUploadingMedia;
  final String? mediaUploadError;

  ImageUploadRulesModel get imageRules =>
      AddPropertyMockData.options.imageRules;

  bool get canAddMoreImages => images.length < imageRules.maxImages;
  bool get hasMinImages => images.length >= imageRules.minImages;

  int get uploadedImagesCount => images
      .where((image) => image.uploadStatus == MediaUploadStatus.uploaded)
      .length;
  bool get allMediaUploaded =>
      images.isNotEmpty &&
      images.every((image) => image.uploadStatus == MediaUploadStatus.uploaded);

  PropertyMediaState copyWith({
    List<UploadedImageModel>? images,
    String? videoUrl,
    String? mediaErrorMessage,
    bool clearMediaError = false,
    bool? isUploadingMedia,
    String? mediaUploadError,
    bool clearMediaUploadError = false,
  }) {
    return PropertyMediaState(
      images: images ?? this.images,
      videoUrl: videoUrl ?? this.videoUrl,
      mediaErrorMessage: clearMediaError
          ? null
          : mediaErrorMessage ?? this.mediaErrorMessage,
      isUploadingMedia: isUploadingMedia ?? this.isUploadingMedia,
      mediaUploadError: clearMediaUploadError
          ? null
          : mediaUploadError ?? this.mediaUploadError,
    );
  }
}
