import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:real_estate_app/features/property/data/models/property_purpose.dart';
import 'package:real_estate_app/features/search/data/models/filter_option_model.dart';

import 'add_property_mock_data.dart';
import 'add_property_state.dart';

/// One cubit for the whole add property flow. Every page reads and writes
/// its own part of the state, so the final API request has all the data.
class AddPropertyCubit extends Cubit<AddPropertyState> {
  AddPropertyCubit() : super(const AddPropertyState());

  // ---------- Options ----------

  // TODO(api): replace the mock data with the options request.
  void loadOptions() {
    emit(state.copyWith(options: AddPropertyMockData.options));
  }

  // ---------- Step 1: basic info ----------

  void selectPropertyType(FilterOptionModel type) {
    emit(state.copyWith(propertyType: type));
  }

  void selectPurpose(PropertyPurpose purpose) {
    emit(state.copyWith(purpose: purpose));
  }

  // Called when the user taps "next" (the text field lives in the view).
  void saveBasicInfo({required String title}) {
    emit(state.copyWith(title: title.trim()));
  }

  // ---------- Step 2: details ----------

  // Selecting a city loads its districts and resets the old district.
  // TODO(api): load the districts of the city from the API.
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

  void selectFinishing(FilterOptionModel finishing) {
    emit(state.copyWith(finishing: finishing));
  }

  // Called when the user taps "next" (the text fields live in the view).
  void saveDetails({
    double? areaSqm,
    int? bedrooms,
    int? bathrooms,
    int? floor,
    String description = '',
  }) {
    emit(
      state.copyWith(
        areaSqm: areaSqm,
        bedrooms: bedrooms,
        bathrooms: bathrooms,
        floor: floor,
        description: description.trim(),
      ),
    );
  }

  // ---------- Step 3: media (teammate) ----------
  // TODO: add / remove images, set video url.

  // ---------- Step 4: price and payment (teammate) ----------

  // Adds the option if it is not selected, removes it otherwise.
  void togglePaymentOption(FilterOptionModel option) {
    final updated = {...state.paymentOptions};
    if (!updated.remove(option)) updated.add(option);
    emit(state.copyWith(paymentOptions: updated));
  }

  // TODO: setPrice, toggleNegotiable, toggleIncludesMaintenance, and submit
  // (build AddPropertyRequestModel from the state and send it to the API).
}