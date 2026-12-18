import 'package:intl/intl.dart';
import 'package:tafkeet/tafkeet.dart';

import 'package:real_estate_app/features/add_property/data/models/add_property_options_response_model.dart';
import 'package:real_estate_app/features/add_property/data/models/image_upload_rules_model.dart';
import 'package:real_estate_app/features/add_property/data/models/uploaded_image_model.dart';
import 'package:real_estate_app/features/add_property/presentation/view_models/add_property_mock_data.dart';
import 'package:real_estate_app/features/property/data/models/property_purpose.dart';
import 'package:real_estate_app/features/search/data/models/filter_option_model.dart';

enum MediaBatchUploadStatus { initial, uploading, success, failure }

class AddPropertyState {
  const AddPropertyState({
    this.options,
    this.districts = const [],
    this.title = '',
    this.propertyType,
    this.purpose,
    this.city,
    this.district,
    this.areaSqm,
    this.bedrooms,
    this.bathrooms,
    this.floor,
    this.finishing,
    this.description = '',
    this.images = const [],
    this.videoUrl = '',
    this.mediaErrorMessage,
    this.mediaUploadStatus = MediaBatchUploadStatus.initial,
    this.mediaUploadError,
    this.price,
    this.isNegotiable = false,
    this.includesMaintenanceAndGarage = false,
    this.paymentOptions = const {},
  });

  final AddPropertyOptionsResponseModel? options;
  final List<FilterOptionModel> districts;

  final String title;
  final FilterOptionModel? propertyType;
  final PropertyPurpose? purpose;

  final FilterOptionModel? city;
  final FilterOptionModel? district;
  final double? areaSqm;
  final int? bedrooms;
  final int? bathrooms;
  final int? floor;
  final FilterOptionModel? finishing;
  final String description;

  final List<UploadedImageModel> images;
  final String videoUrl;
  final String? mediaErrorMessage;
  final MediaBatchUploadStatus mediaUploadStatus;
  final String? mediaUploadError;

  final double? price;
  final bool isNegotiable;
  final bool includesMaintenanceAndGarage;
  final Set<FilterOptionModel> paymentOptions;

  ImageUploadRulesModel get imageRules =>
      options?.imageRules ?? AddPropertyMockData.options.imageRules;

  bool get canAddMoreImages => images.length < imageRules.maxImages;
  bool get hasMinImages => images.length >= imageRules.minImages;

  bool get isUploadingMedia =>
      mediaUploadStatus == MediaBatchUploadStatus.uploading;
  int get uploadedImagesCount => images
      .where((image) => image.uploadStatus == MediaUploadStatus.uploaded)
      .length;
  bool get hasFailedMedia =>
      images.any((image) => image.uploadStatus == MediaUploadStatus.failed);
  bool get allMediaUploaded =>
      images.isNotEmpty &&
      images.every((image) => image.uploadStatus == MediaUploadStatus.uploaded);

  String get formattedPrice => (price != null && price! > 0)
      ? NumberFormat('#,##0', 'en').format(price!.round())
      : '';

  String? get priceInWords => (price != null && price! > 0)
      ? Tafkeet.convert(
          price!.roundToDouble(),
          lang: Language.ar,
          currency: Currency.EGP,
          suffix: 'فقط لا غير',
        )
      : null;

  AddPropertyState copyWith({
    AddPropertyOptionsResponseModel? options,
    List<FilterOptionModel>? districts,
    String? title,
    FilterOptionModel? propertyType,
    PropertyPurpose? purpose,
    FilterOptionModel? city,
    FilterOptionModel? district,
    bool clearDistrict = false,
    double? areaSqm,
    int? bedrooms,
    int? bathrooms,
    int? floor,
    FilterOptionModel? finishing,
    String? description,
    List<UploadedImageModel>? images,
    String? videoUrl,
    String? mediaErrorMessage,
    bool clearMediaError = false,
    MediaBatchUploadStatus? mediaUploadStatus,
    String? mediaUploadError,
    bool clearMediaUploadError = false,
    double? price,
    bool clearPrice = false,
    bool? isNegotiable,
    bool? includesMaintenanceAndGarage,
    Set<FilterOptionModel>? paymentOptions,
  }) {
    return AddPropertyState(
      options: options ?? this.options,
      districts: districts ?? this.districts,
      title: title ?? this.title,
      propertyType: propertyType ?? this.propertyType,
      purpose: purpose ?? this.purpose,
      city: city ?? this.city,
      district: clearDistrict ? null : district ?? this.district,
      areaSqm: areaSqm ?? this.areaSqm,
      bedrooms: bedrooms ?? this.bedrooms,
      bathrooms: bathrooms ?? this.bathrooms,
      floor: floor ?? this.floor,
      finishing: finishing ?? this.finishing,
      description: description ?? this.description,
      images: images ?? this.images,
      videoUrl: videoUrl ?? this.videoUrl,
      mediaErrorMessage: clearMediaError
          ? null
          : mediaErrorMessage ?? this.mediaErrorMessage,
      mediaUploadStatus: mediaUploadStatus ?? this.mediaUploadStatus,
      mediaUploadError: clearMediaUploadError
          ? null
          : mediaUploadError ?? this.mediaUploadError,
      price: clearPrice ? null : price ?? this.price,
      isNegotiable: isNegotiable ?? this.isNegotiable,
      includesMaintenanceAndGarage:
          includesMaintenanceAndGarage ?? this.includesMaintenanceAndGarage,
      paymentOptions: paymentOptions ?? this.paymentOptions,
    );
  }
}
