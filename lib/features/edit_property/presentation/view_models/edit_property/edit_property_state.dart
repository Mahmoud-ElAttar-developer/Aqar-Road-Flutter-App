import 'package:real_estate_app/features/edit_property/presentation/models/edit_property_ui_models.dart';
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

class EditPropertyState {
  const EditPropertyState({
    this.status = EditPropertyStatus.initial,
    this.initialData,
    this.title = '',
    this.description = '',
    this.propertyType,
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
    this.videoLink = '',
    this.hasValidated = false,
    this.validationErrors = const {},
    this.propertyTypeOptions = const [],
    this.loadErrorMessage,
    this.saveStatus = EditPropertySaveStatus.idle,
    this.saveErrorMessage,
  });

  final EditPropertyStatus status;
  final EditPropertyInitialData? initialData;
  final String title;
  final String description;
  final FilterOptionModel? propertyType;
  final PropertyPurpose? purpose;
  final String? rentPeriod;
  final double? price;
  final String currency;
  final double? areaSize;
  final String areaUnit;
  final int? bedroomsCount;
  final int? bathroomsCount;
  final int? floor;
  final FilterOptionModel? finishing;
  final String country;
  final FilterOptionModel? governorate;
  final FilterOptionModel? city;
  final String? neighborhood;
  final String address;
  final String postalCode;
  final double? latitude;
  final double? longitude;
  final bool isNegotiable;
  final Set<FilterOptionModel> paymentOptions;
  final String videoLink;
  final bool hasValidated;
  final Map<EditPropertyField, String> validationErrors;
  final List<FilterOptionModel> propertyTypeOptions;
  final String? loadErrorMessage;
  final EditPropertySaveStatus saveStatus;
  final String? saveErrorMessage;

  EditPropertyState copyWith({
    EditPropertyStatus? status,
    EditPropertyInitialData? initialData,
    String? title,
    String? description,
    FilterOptionModel? propertyType,
    bool clearPropertyType = false,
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
    bool clearFinishing = false,
    String? country,
    FilterOptionModel? governorate,
    bool clearGovernorate = false,
    FilterOptionModel? city,
    bool clearCity = false,
    String? neighborhood,
    bool clearNeighborhood = false,
    String? address,
    String? postalCode,
    double? latitude,
    bool clearLatitude = false,
    double? longitude,
    bool clearLongitude = false,
    bool? isNegotiable,
    Set<FilterOptionModel>? paymentOptions,
    String? videoLink,
    bool? hasValidated,
    Map<EditPropertyField, String>? validationErrors,
    List<FilterOptionModel>? propertyTypeOptions,
    String? loadErrorMessage,
    bool clearLoadError = false,
    EditPropertySaveStatus? saveStatus,
    String? saveErrorMessage,
    bool clearSaveError = false,
  }) {
    return EditPropertyState(
      status: status ?? this.status,
      initialData: initialData ?? this.initialData,
      title: title ?? this.title,
      description: description ?? this.description,
      propertyType: clearPropertyType
          ? null
          : propertyType ?? this.propertyType,
      purpose: clearPurpose ? null : purpose ?? this.purpose,
      rentPeriod: clearRentPeriod ? null : rentPeriod ?? this.rentPeriod,
      price: clearPrice ? null : price ?? this.price,
      currency: currency ?? this.currency,
      areaSize: clearAreaSize ? null : areaSize ?? this.areaSize,
      areaUnit: areaUnit ?? this.areaUnit,
      bedroomsCount: clearBedroomsCount
          ? null
          : bedroomsCount ?? this.bedroomsCount,
      bathroomsCount: clearBathroomsCount
          ? null
          : bathroomsCount ?? this.bathroomsCount,
      floor: clearFloor ? null : floor ?? this.floor,
      finishing: clearFinishing ? null : finishing ?? this.finishing,
      country: country ?? this.country,
      governorate: clearGovernorate ? null : governorate ?? this.governorate,
      city: clearCity ? null : city ?? this.city,
      neighborhood: clearNeighborhood
          ? null
          : neighborhood ?? this.neighborhood,
      address: address ?? this.address,
      postalCode: postalCode ?? this.postalCode,
      latitude: clearLatitude ? null : latitude ?? this.latitude,
      longitude: clearLongitude ? null : longitude ?? this.longitude,
      isNegotiable: isNegotiable ?? this.isNegotiable,
      paymentOptions: paymentOptions ?? this.paymentOptions,
      videoLink: videoLink ?? this.videoLink,
      hasValidated: hasValidated ?? this.hasValidated,
      validationErrors: validationErrors ?? this.validationErrors,
      propertyTypeOptions: propertyTypeOptions ?? this.propertyTypeOptions,
      loadErrorMessage: clearLoadError
          ? null
          : loadErrorMessage ?? this.loadErrorMessage,
      saveStatus: saveStatus ?? this.saveStatus,
      saveErrorMessage: clearSaveError
          ? null
          : saveErrorMessage ?? this.saveErrorMessage,
    );
  }
}
