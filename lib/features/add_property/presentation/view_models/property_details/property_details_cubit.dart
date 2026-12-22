import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:real_estate_app/features/search/data/models/filter_option_model.dart';

import '../add_property_mock_data.dart';
import 'property_details_state.dart';

class PropertyDetailsCubit extends Cubit<PropertyDetailsState> {
  PropertyDetailsCubit() : super(const PropertyDetailsState());

  // Temporary mock governorates list.
  List<FilterOptionModel> get governorates => AddPropertyMockData.governorates;

  // Cities are filtered according to the selected governorate.
  List<FilterOptionModel> get cities => state.cities;

  // Districts remain mock data until the API supports them.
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

  // Country and governorate.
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

  // When governorate changes, clear the old city and district.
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

  // Property address and postal code.
  void savePropertyAddress(String address) {
    emit(state.copyWith(propertyAddress: address.trim()));
  }

  void savePostalCode(String postalCode) {
    emit(state.copyWith(postalCode: postalCode.trim()));
  }

  // Map location.
  void saveLocation({required double latitude, required double longitude}) {
    emit(state.copyWith(latitude: latitude, longitude: longitude));
  }

  void clearLocation() {
    emit(state.copyWith(clearLatitude: true, clearLongitude: true));
  }

  // Area unit.
  void selectAreaUnit(String areaUnit) {
    emit(state.copyWith(areaUnit: areaUnit));
  }

  // Finishing remains mock data for now.
  void selectFinishing(FilterOptionModel finishing) {
    emit(state.copyWith(finishing: finishing));
  }

  // Save all step 2 details.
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
