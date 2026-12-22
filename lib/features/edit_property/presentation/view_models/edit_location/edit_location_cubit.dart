import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:real_estate_app/features/edit_property/presentation/view_models/edit_location/edit_location_state.dart';
import 'package:real_estate_app/features/search/data/models/filter_option_model.dart';

class EditLocationCubit extends Cubit<EditLocationState> {
  EditLocationCubit() : super(const EditLocationState());

  void seed(EditLocationState value) => emit(value);

  void selectCountry(String value) {
    if (value == state.country) return;
    emit(state.copyWith(country: value, clearGovernorate: true, clearCity: true));
  }

  void selectGovernorate(FilterOptionModel value) {
    if (value == state.governorate) return;
    emit(state.copyWith(governorate: value, clearCity: true));
  }

  void selectCity(FilterOptionModel value) => emit(state.copyWith(city: value));

  void updateNeighborhood(String value) =>
      emit(state.copyWith(neighborhood: value));

  void updateAddress(String value) => emit(state.copyWith(address: value));

  void updatePostalCode(String value) =>
      emit(state.copyWith(postalCode: value));

  void updateCoordinates({
    required double latitude,
    required double longitude,
  }) => emit(state.copyWith(latitude: latitude, longitude: longitude));
}
