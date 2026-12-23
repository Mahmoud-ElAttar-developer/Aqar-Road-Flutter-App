import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:real_estate_app/features/search/data/models/filter_option_model.dart';

import '../add_property_mock_data.dart';
import 'property_details_state.dart';

class PropertyDetailsCubit extends Cubit<PropertyDetailsState> {
  PropertyDetailsCubit() : super(const PropertyDetailsState());

  List<FilterOptionModel> get governorates => AddPropertyMockData.governorates;

  List<FilterOptionModel> get cities => state.cities;

  void selectCity(FilterOptionModel city) {
    emit(
      state.copyWith(
        city: city,
        districts: AddPropertyMockData.districtsOf(city.id),
        clearDistrict: true,
      ),
    );
  }

  void selectDistrict(FilterOptionModel district) {
    emit(state.copyWith(district: district));
  }

  void selectCountry(String country) {
    emit(
      state.copyWith(
        country: country,
        clearGovernorate: true,
        clearCity: true,
        clearDistrict: true,
        districts: const [],
      ),
    );
  }

  void selectGovernorate(FilterOptionModel governorate) {
    emit(
      state.copyWith(
        governorate: governorate,
        clearCity: true,
        clearDistrict: true,
        districts: const [],
      ),
    );
  }

  void savePropertyAddress(String address) {
    emit(state.copyWith(propertyAddress: address.trim()));
  }

  void savePostalCode(String postalCode) {
    emit(state.copyWith(postalCode: postalCode.trim()));
  }

  void saveLocation({
    required double latitude,
    required double longitude,
    String? locationName,
  }) {
    emit(
      state.copyWith(
        latitude: latitude,
        longitude: longitude,
        locationName: locationName,
        clearLocationName: locationName == null,
      ),
    );
  }

  void clearLocation() {
    emit(
      state.copyWith(
        clearLatitude: true,
        clearLongitude: true,
        clearLocationName: true,
      ),
    );
  }

  void selectAreaUnit(String areaUnit) {
    emit(state.copyWith(areaUnit: areaUnit));
  }

  void selectFinishing(FilterOptionModel finishing) {
    emit(state.copyWith(finishing: finishing));
  }

  void saveDetails({
    double? areaSqm,
    int? bedrooms,
    int? bathrooms,
    int? floor,
    String description = '',
    String? propertyAddress,
    String? postalCode,
    String? areaUnit,
  }) {
    emit(
      state.copyWith(
        areaSqm: areaSqm,
        clearAreaSqm: areaSqm == null,
        bedrooms: bedrooms,
        clearBedrooms: bedrooms == null,
        bathrooms: bathrooms,
        clearBathrooms: bathrooms == null,
        floor: floor,
        clearFloor: floor == null,
        description: description.trim(),
        propertyAddress: propertyAddress?.trim(),
        postalCode: postalCode?.trim(),
        areaUnit: areaUnit,
      ),
    );
  }
}
