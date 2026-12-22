import 'package:real_estate_app/features/edit_property/presentation/models/edit_property_server_image.dart';
import 'package:real_estate_app/features/edit_property/presentation/view_models/edit_basic_info/edit_basic_info_state.dart';
import 'package:real_estate_app/features/edit_property/presentation/view_models/edit_details/edit_details_state.dart';
import 'package:real_estate_app/features/edit_property/presentation/view_models/edit_location/edit_location_state.dart';
import 'package:real_estate_app/features/edit_property/presentation/view_models/edit_pricing/edit_pricing_state.dart';
import 'package:real_estate_app/features/property/data/models/property_purpose.dart';
import 'package:real_estate_app/features/search/data/models/filter_option_model.dart';

enum EditPropertyField {
  title,
  description,
  propertyType,
  purpose,
  rentPeriod,
  price,
  currency,
  areaSize,
  areaUnit,
  bedrooms,
  bathrooms,
  country,
  governorate,
  city,
  address,
  postalCode,
}

enum EditPropertyStatus { initial, loading, loaded, loadFailure }

enum EditPropertySaveStatus { idle, saving, succeeded, failed }

class EditPropertySummary {
  const EditPropertySummary({
    required this.title,
    required this.propertyType,
    required this.purpose,
    required this.status,
    required this.imageUrl,
    required this.isDemoData,
  });

  final String title, propertyType, purpose, status, imageUrl;
  final bool isDemoData;

  EditPropertySummary copyWith({
    String? title,
    String? propertyType,
    String? purpose,
    String? imageUrl,
  }) => EditPropertySummary(
    title: title ?? this.title,
    propertyType: propertyType ?? this.propertyType,
    purpose: purpose ?? this.purpose,
    status: status,
    imageUrl: imageUrl ?? this.imageUrl,
    isDemoData: isDemoData,
  );
}

class EditPropertyState {
  const EditPropertyState({
    this.status = EditPropertyStatus.initial,
    this.summary,
    this.title = '',
    this.description = '',
    this.propertyType,
    this.propertyTypeIsResidential,
    this.purpose,
    this.rentPeriod,
    this.price,
    this.currency = '',
    this.areaSize,
    this.areaUnit = '',
    this.bedroomsCount,
    this.bathroomsCount,
    this.floor,
    this.finishing,
    this.country = '',
    this.governorate,
    this.city,
    this.neighborhood,
    this.address = '',
    this.postalCode = '',
    this.latitude,
    this.longitude,
    this.isNegotiable = false,
    this.paymentOptions = const {},
    this.hasValidated = false,
    this.validationErrors = const {},
    this.propertyTypeOptions = const [],
    this.serverImages = const [],
    this.loadRevision = 0,
    this.loadErrorMessage,
    this.saveStatus = EditPropertySaveStatus.idle,
    this.saveErrorMessage,
  });

  final EditPropertyStatus status;
  final EditPropertySummary? summary;
  final String title, description, currency, areaUnit, country, address, postalCode;
  final FilterOptionModel? propertyType, finishing, governorate, city;
  final bool? propertyTypeIsResidential;
  final PropertyPurpose? purpose;
  final String? rentPeriod, neighborhood, loadErrorMessage, saveErrorMessage;
  final double? price, areaSize, latitude, longitude;
  final int? bedroomsCount, bathroomsCount, floor;
  final bool isNegotiable, hasValidated;
  final Set<FilterOptionModel> paymentOptions;
  final Map<EditPropertyField, String> validationErrors;
  final List<FilterOptionModel> propertyTypeOptions;
  final List<EditPropertyServerImage> serverImages;
  final int loadRevision;
  final EditPropertySaveStatus saveStatus;

  bool get allowsRooms => propertyTypeIsResidential ?? true;

  EditBasicInfoState get basicInfo => EditBasicInfoState(
    title: title,
    description: description,
    propertyType: propertyType,
    propertyTypeIsResidential: propertyTypeIsResidential,
    purpose: purpose,
    propertyTypeOptions: propertyTypeOptions,
  );

  EditPricingState get pricing => EditPricingState(
    price: price,
    currency: currency,
    rentPeriod: rentPeriod,
    isNegotiable: isNegotiable,
    paymentOptions: paymentOptions,
  );

  EditDetailsState get details => EditDetailsState(
    areaSize: areaSize,
    areaUnit: areaUnit,
    bedroomsCount: bedroomsCount,
    bathroomsCount: bathroomsCount,
    floor: floor,
    finishing: finishing,
  );

  EditLocationState get location => EditLocationState(
    country: country,
    governorate: governorate,
    city: city,
    neighborhood: neighborhood,
    address: address,
    postalCode: postalCode,
    latitude: latitude,
    longitude: longitude,
  );

  EditPropertyState withSections({
    EditBasicInfoState? basicInfo,
    EditPricingState? pricing,
    EditDetailsState? details,
    EditLocationState? location,
  }) => EditPropertyState(
    status: status,
    summary: summary,
    title: basicInfo?.title ?? title,
    description: basicInfo?.description ?? description,
    propertyType: basicInfo != null ? basicInfo.propertyType : propertyType,
    propertyTypeIsResidential: basicInfo != null
        ? basicInfo.propertyTypeIsResidential
        : propertyTypeIsResidential,
    purpose: basicInfo != null ? basicInfo.purpose : purpose,
    propertyTypeOptions: basicInfo?.propertyTypeOptions ?? propertyTypeOptions,
    price: pricing != null ? pricing.price : price,
    currency: pricing?.currency ?? currency,
    rentPeriod: pricing != null ? pricing.rentPeriod : rentPeriod,
    isNegotiable: pricing?.isNegotiable ?? isNegotiable,
    paymentOptions: pricing?.paymentOptions ?? paymentOptions,
    areaSize: details != null ? details.areaSize : areaSize,
    areaUnit: details?.areaUnit ?? areaUnit,
    bedroomsCount: details != null ? details.bedroomsCount : bedroomsCount,
    bathroomsCount: details != null ? details.bathroomsCount : bathroomsCount,
    floor: details != null ? details.floor : floor,
    finishing: details != null ? details.finishing : finishing,
    country: location?.country ?? country,
    governorate: location != null ? location.governorate : governorate,
    city: location != null ? location.city : city,
    neighborhood: location != null ? location.neighborhood : neighborhood,
    address: location?.address ?? address,
    postalCode: location?.postalCode ?? postalCode,
    latitude: location != null ? location.latitude : latitude,
    longitude: location != null ? location.longitude : longitude,
    hasValidated: hasValidated,
    validationErrors: validationErrors,
    serverImages: serverImages,
    loadRevision: loadRevision,
    loadErrorMessage: loadErrorMessage,
    saveStatus: saveStatus,
    saveErrorMessage: saveErrorMessage,
  );

  EditPropertyState copyWith({
    EditPropertyStatus? status,
    EditPropertySummary? summary,
    String? title,
    String? description,
    FilterOptionModel? propertyType,
    bool? propertyTypeIsResidential,
    bool clearPropertyTypeIsResidential = false,
    PropertyPurpose? purpose,
    bool clearPurpose = false,
    String? rentPeriod,
    bool clearRentPeriod = false,
    double? price,
    bool clearPrice = false,
    String? currency,
    double? areaSize,
    bool clearAreaSize = false,
    String? areaUnit,
    int? bedroomsCount,
    bool clearBedroomsCount = false,
    int? bathroomsCount,
    bool clearBathroomsCount = false,
    int? floor,
    bool clearFloor = false,
    FilterOptionModel? finishing,
    String? country,
    FilterOptionModel? governorate,
    bool clearGovernorate = false,
    FilterOptionModel? city,
    bool clearCity = false,
    String? neighborhood,
    String? address,
    String? postalCode,
    double? latitude,
    double? longitude,
    bool? isNegotiable,
    Set<FilterOptionModel>? paymentOptions,
    bool? hasValidated,
    Map<EditPropertyField, String>? validationErrors,
    List<FilterOptionModel>? propertyTypeOptions,
    List<EditPropertyServerImage>? serverImages,
    int? loadRevision,
    String? loadErrorMessage,
    bool clearLoadError = false,
    EditPropertySaveStatus? saveStatus,
    String? saveErrorMessage,
    bool clearSaveError = false,
  }) => EditPropertyState(
    status: status ?? this.status,
    summary: summary ?? this.summary,
    title: title ?? this.title,
    description: description ?? this.description,
    propertyType: propertyType ?? this.propertyType,
    propertyTypeIsResidential: clearPropertyTypeIsResidential
        ? null
        : propertyTypeIsResidential ?? this.propertyTypeIsResidential,
    purpose: clearPurpose ? null : purpose ?? this.purpose,
    rentPeriod: clearRentPeriod ? null : rentPeriod ?? this.rentPeriod,
    price: clearPrice ? null : price ?? this.price,
    currency: currency ?? this.currency,
    areaSize: clearAreaSize ? null : areaSize ?? this.areaSize,
    areaUnit: areaUnit ?? this.areaUnit,
    bedroomsCount: clearBedroomsCount ? null : bedroomsCount ?? this.bedroomsCount,
    bathroomsCount: clearBathroomsCount
        ? null
        : bathroomsCount ?? this.bathroomsCount,
    floor: clearFloor ? null : floor ?? this.floor,
    finishing: finishing ?? this.finishing,
    country: country ?? this.country,
    governorate: clearGovernorate ? null : governorate ?? this.governorate,
    city: clearCity ? null : city ?? this.city,
    neighborhood: neighborhood ?? this.neighborhood,
    address: address ?? this.address,
    postalCode: postalCode ?? this.postalCode,
    latitude: latitude ?? this.latitude,
    longitude: longitude ?? this.longitude,
    isNegotiable: isNegotiable ?? this.isNegotiable,
    paymentOptions: paymentOptions ?? this.paymentOptions,
    hasValidated: hasValidated ?? this.hasValidated,
    validationErrors: validationErrors ?? this.validationErrors,
    propertyTypeOptions: propertyTypeOptions ?? this.propertyTypeOptions,
    serverImages: serverImages ?? this.serverImages,
    loadRevision: loadRevision ?? this.loadRevision,
    loadErrorMessage: clearLoadError
        ? null
        : loadErrorMessage ?? this.loadErrorMessage,
    saveStatus: saveStatus ?? this.saveStatus,
    saveErrorMessage: clearSaveError
        ? null
        : saveErrorMessage ?? this.saveErrorMessage,
  );
}
