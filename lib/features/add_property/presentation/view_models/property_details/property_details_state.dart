import 'package:real_estate_app/features/add_property/presentation/view_models/add_property_mock_data.dart';
import 'package:real_estate_app/features/search/data/models/filter_option_model.dart';

class PropertyDetailsState {
  const PropertyDetailsState({
    this.districts = const [],
    this.city,
    this.district,
    this.country = 'مصر',
    this.governorate,
    this.propertyAddress = '',
    this.locationName,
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
  });

  final List<FilterOptionModel> districts;

  final FilterOptionModel? city;
  final FilterOptionModel? district;

  final String country;
  final FilterOptionModel? governorate;

  final String propertyAddress;
  final String? locationName;
  final String postalCode;

  final double? latitude;
  final double? longitude;

  final String areaUnit;
  final double? areaSqm;
  final int? bedrooms;
  final int? bathrooms;
  final int? floor;
  final FilterOptionModel? finishing;
  final String description;

  List<FilterOptionModel> get cities {
    if (governorate == null) {
      return const [];
    }

    return AddPropertyMockData.citiesOf(governorate!.id);
  }

  List<FilterOptionModel> get finishingTypes =>
      AddPropertyMockData.options.finishingTypes;

  PropertyDetailsState copyWith({
    List<FilterOptionModel>? districts,
    FilterOptionModel? city,
    bool clearCity = false,
    FilterOptionModel? district,
    bool clearDistrict = false,
    String? country,
    FilterOptionModel? governorate,
    bool clearGovernorate = false,
    String? propertyAddress,
    String? locationName,
    bool clearLocationName = false,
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
  }) {
    return PropertyDetailsState(
      districts: districts ?? this.districts,
      city: clearCity ? null : city ?? this.city,
      district: clearDistrict ? null : district ?? this.district,
      country: country ?? this.country,
      governorate: clearGovernorate ? null : governorate ?? this.governorate,
      propertyAddress: propertyAddress ?? this.propertyAddress,
      locationName: clearLocationName
          ? null
          : locationName ?? this.locationName,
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
    );
  }
}
