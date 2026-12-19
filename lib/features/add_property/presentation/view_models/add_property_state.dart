import 'package:intl/intl.dart';
import 'package:tafkeet/tafkeet.dart';

import 'package:real_estate_app/features/add_property/data/models/add_property_options_response_model.dart';
import 'package:real_estate_app/features/add_property/data/models/add_property_response_model.dart';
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
    this.rentPeriod,
    this.city,
    this.district,
    this.country = 'مصر',
    this.governorate,
    this.propertyAddress = '',
    this.postalCode = '',
    this.latitude,
    this.longitude,
    this.areaUnit = 'SquareMeter',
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
    this.isPublishing = false,
    this.publishError,
    this.publishedProperty,
  });

  final AddPropertyOptionsResponseModel? options;
  final List<FilterOptionModel> districts;

  // Step 1: Basic information.
  final String title;
  final FilterOptionModel? propertyType;
  final PropertyPurpose? purpose;
  final String? rentPeriod;

  // Step 2: Location details.
  final FilterOptionModel? city;
  final FilterOptionModel? district;
  final String country;
  final FilterOptionModel? governorate;
  final String propertyAddress;
  final String postalCode;
  final double? latitude;
  final double? longitude;

  // Property details.
  final String areaUnit;
  final double? areaSqm;
  final int? bedrooms;
  final int? bathrooms;
  final int? floor;
  final FilterOptionModel? finishing;
  final String description;

  // Step 3: Media.
  final List<UploadedImageModel> images;
  final String videoUrl;
  final String? mediaErrorMessage;
  final MediaBatchUploadStatus mediaUploadStatus;
  final String? mediaUploadError;

  // Step 4: Price and payment.
  final double? price;
  final bool isNegotiable;
  final bool includesMaintenanceAndGarage;
  final Set<FilterOptionModel> paymentOptions;

  // Publishing.
  final bool isPublishing;
  final String? publishError;
  final AddPropertyResponseModel? publishedProperty;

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
    String? rentPeriod,
    FilterOptionModel? city,
    FilterOptionModel? district,
    bool clearDistrict = false,
    String? country,
    FilterOptionModel? governorate,
    bool clearGovernorate = false,
    String? propertyAddress,
    String? postalCode,
    double? latitude,
    bool clearLatitude = false,
    double? longitude,
    bool clearLongitude = false,
    String? areaUnit,
    double? areaSqm,
    bool clearAreaSqm = false,
    int? bedrooms,
    bool clearBedrooms = false,
    int? bathrooms,
    bool clearBathrooms = false,
    int? floor,
    bool clearFloor = false,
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
    bool clearRentPeriod = false,
    bool? isPublishing,
    String? publishError,
    bool clearPublishError = false,
    AddPropertyResponseModel? publishedProperty,
  }) {
    return AddPropertyState(
      options: options ?? this.options,
      districts: districts ?? this.districts,
      title: title ?? this.title,
      propertyType: propertyType ?? this.propertyType,
      purpose: purpose ?? this.purpose,
      rentPeriod: clearRentPeriod ? null : rentPeriod ?? this.rentPeriod,
      city: city ?? this.city,
      district: clearDistrict ? null : district ?? this.district,
      country: country ?? this.country,
      governorate: clearGovernorate ? null : governorate ?? this.governorate,
      propertyAddress: propertyAddress ?? this.propertyAddress,
      postalCode: postalCode ?? this.postalCode,
      latitude: clearLatitude ? null : latitude ?? this.latitude,
      longitude: clearLongitude ? null : longitude ?? this.longitude,
      areaUnit: areaUnit ?? this.areaUnit,
      areaSqm: clearAreaSqm ? null : areaSqm ?? this.areaSqm,
      bedrooms: clearBedrooms ? null : bedrooms ?? this.bedrooms,
      bathrooms: clearBathrooms ? null : bathrooms ?? this.bathrooms,
      floor: clearFloor ? null : floor ?? this.floor,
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
      isPublishing: isPublishing ?? this.isPublishing,
      publishError: clearPublishError
          ? null
          : publishError ?? this.publishError,
      publishedProperty: publishedProperty ?? this.publishedProperty,
    );
  }
}
