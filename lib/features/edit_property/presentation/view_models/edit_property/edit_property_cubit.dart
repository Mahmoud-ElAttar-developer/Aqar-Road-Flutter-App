import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:real_estate_app/features/edit_property/presentation/view_models/edit_property_demo_data.dart';
import 'package:real_estate_app/features/edit_property/presentation/view_models/edit_property/edit_property_state.dart';
import 'package:real_estate_app/features/edit_property/presentation/validators/edit_property_validator.dart';
import 'package:real_estate_app/features/home/data/models/property_card_model.dart';
import 'package:real_estate_app/features/property/data/models/property_purpose.dart';
import 'package:real_estate_app/features/search/data/models/filter_option_model.dart';

class EditPropertyCubit extends Cubit<EditPropertyState> {
  EditPropertyCubit({required this.propertyId, this.property})
    : super(const EditPropertyState());

  final String propertyId;
  final PropertyCardModel? property;

  // TODO(api): Load property details from the repository.
  void loadProperty() {
    if (isClosed) return;

    emit(const EditPropertyState(status: EditPropertyStatus.loading));
    final initialData = EditPropertyDemoData.forProperty(property);
    final supported = initialData.supportedFields;
    emit(
      EditPropertyState(
        status: EditPropertyStatus.loaded,
        initialData: initialData,
        title: initialData.title,
        description: supported.description,
        propertyType: supported.propertyType,
        purpose: supported.purpose,
        rentPeriod: supported.rentPeriod,
        price: supported.price,
        currency: supported.currency,
        areaSize: supported.areaSize,
        areaUnit: supported.areaUnit,
        bedroomsCount: supported.bedroomsCount,
        bathroomsCount: supported.bathroomsCount,
        floor: initialData.localOnlyFields.floor,
        finishing: initialData.localOnlyFields.finishing,
        country: supported.country,
        governorate: supported.governorate,
        city: supported.city,
        neighborhood: initialData.backendConfirmationFields.neighborhood,
        address: supported.address,
        postalCode: supported.postalCode,
        latitude: supported.latitude,
        longitude: supported.longitude,
        isNegotiable: initialData.localOnlyFields.isNegotiable,
        paymentOptions: initialData.localOnlyFields.paymentOptions,
        videoLink: initialData.localOnlyFields.videoLink,
      ),
    );
  }

  EditPropertyField? validateFields() {
    final errors = EditPropertyValidator.validate(state);
    emit(state.copyWith(hasValidated: true, validationErrors: errors));
    return errors.isEmpty ? null : errors.keys.first;
  }

  void updateTitle(String value) => _emitUpdated(state.copyWith(title: value));

  void updateDescription(String value) =>
      _emitUpdated(state.copyWith(description: value));

  void selectPropertyType(FilterOptionModel value) =>
      _emitUpdated(state.copyWith(propertyType: value));

  void selectPurpose(PropertyPurpose value) {
    _emitUpdated(
      state.copyWith(
        purpose: value,
        clearPurpose: value == PropertyPurpose.unknown,
        clearRentPeriod: value != PropertyPurpose.rent,
      ),
    );
  }

  void selectRentPeriod(String value) =>
      _emitUpdated(state.copyWith(rentPeriod: value));

  void updatePrice(double? value) =>
      _emitUpdated(state.copyWith(price: value, clearPrice: value == null));

  void selectCurrency(String value) =>
      _emitUpdated(state.copyWith(currency: value));

  void updateAreaSize(double? value) => _emitUpdated(
    state.copyWith(areaSize: value, clearAreaSize: value == null),
  );

  void selectAreaUnit(String value) =>
      _emitUpdated(state.copyWith(areaUnit: value));

  void updateBedrooms(int? value) => _emitUpdated(
    state.copyWith(bedroomsCount: value, clearBedroomsCount: value == null),
  );

  void updateBathrooms(int? value) => _emitUpdated(
    state.copyWith(bathroomsCount: value, clearBathroomsCount: value == null),
  );

  void updateFloor(int? value) =>
      _emitUpdated(state.copyWith(floor: value, clearFloor: value == null));

  void selectFinishing(FilterOptionModel value) =>
      _emitUpdated(state.copyWith(finishing: value));

  void selectCountry(String value) {
    if (value == state.country) return;
    _emitUpdated(state.copyWith(country: value, clearGovernorate: true));
  }

  void selectGovernorate(FilterOptionModel value) =>
      _emitUpdated(state.copyWith(governorate: value));

  void selectCity(FilterOptionModel value) =>
      _emitUpdated(state.copyWith(city: value));

  void updateNeighborhood(String value) =>
      _emitUpdated(state.copyWith(neighborhood: value));

  void updateAddress(String value) =>
      _emitUpdated(state.copyWith(address: value));

  void updatePostalCode(String value) =>
      _emitUpdated(state.copyWith(postalCode: value));

  void setNegotiable(bool value) =>
      _emitUpdated(state.copyWith(isNegotiable: value));

  void togglePaymentOption(FilterOptionModel value) {
    final updated = {...state.paymentOptions};
    if (!updated.remove(value)) updated.add(value);
    _emitUpdated(state.copyWith(paymentOptions: updated));
  }

  void updateVideoLink(String value) =>
      _emitUpdated(state.copyWith(videoLink: value));

  void _emitUpdated(EditPropertyState updated) {
    if (state.hasValidated) {
      final errors = EditPropertyValidator.validate(updated);
      emit(updated.copyWith(hasValidated: true, validationErrors: errors));
      return;
    }

    emit(updated);
  }
}
