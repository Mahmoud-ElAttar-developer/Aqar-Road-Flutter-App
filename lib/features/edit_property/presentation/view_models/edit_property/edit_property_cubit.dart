import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:real_estate_app/core/errors/error_handler.dart';
import 'package:real_estate_app/core/errors/failures.dart';
import 'package:real_estate_app/features/edit_property/data/models/edit_property_update_request_model.dart';
import 'package:real_estate_app/features/edit_property/data/repositories/edit_property_repository.dart';
import 'package:real_estate_app/features/edit_property/presentation/models/edit_property_ui_models.dart';
import 'package:real_estate_app/features/edit_property/presentation/view_models/edit_property_demo_data.dart';
import 'package:real_estate_app/features/edit_property/presentation/view_models/edit_property/edit_property_state.dart';
import 'package:real_estate_app/features/edit_property/presentation/validators/edit_property_validator.dart';
import 'package:real_estate_app/features/property/data/models/property_purpose.dart';
import 'package:real_estate_app/features/search/data/models/filter_option_model.dart';

class EditPropertyCubit extends Cubit<EditPropertyState> {
  EditPropertyCubit({
    required this.propertyId,
    required EditPropertyRepository? repository,
    this.demoData,
  }) : _repository = repository,
       super(const EditPropertyState());

  final String propertyId;
  final EditPropertyRepository? _repository;
  final EditPropertyInitialData? demoData;
  bool _isSaving = false;

  Future<void> loadProperty() async {
    if (isClosed) return;

    emit(
      state.copyWith(
        status: EditPropertyStatus.loading,
        clearLoadError: true,
        saveStatus: EditPropertySaveStatus.idle,
        clearSaveError: true,
      ),
    );

    if (demoData != null) {
      final type = demoData!.supportedFields.propertyType;
      emit(_stateFromInitialData(demoData!, type == null ? const [] : [type]));
      return;
    }

    final repository = _repository;
    if (repository == null || propertyId.trim().isEmpty) {
      emit(
        state.copyWith(
          status: EditPropertyStatus.loadFailure,
          loadErrorMessage: 'تعذر تحميل بيانات العقار',
        ),
      );
      return;
    }

    try {
      final detailsFuture = repository.getPropertyDetails(propertyId);
      final propertyTypesFuture = repository.getActivePropertyTypes();
      final details = await detailsFuture;
      final propertyTypes = await propertyTypesFuture;
      if (isClosed) return;

      final initialData = EditPropertyInitialData.fromDetails(
        propertyId: propertyId,
        details: details,
        propertyTypeOptions: propertyTypes,
      );
      emit(_stateFromInitialData(initialData, propertyTypes));
    } catch (error) {
      if (isClosed) return;
      emit(
        state.copyWith(
          status: EditPropertyStatus.loadFailure,
          loadErrorMessage: _mapErrorMessage(error),
        ),
      );
    }
  }

  EditPropertyState _stateFromInitialData(
    EditPropertyInitialData initialData,
    List<FilterOptionModel> propertyTypes,
  ) {
    final supported = initialData.supportedFields;
    final localOnly = initialData.localOnlyFields;
    return EditPropertyState(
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
      floor: localOnly.floor,
      finishing: localOnly.finishing,
      country: supported.country,
      governorate: supported.governorate,
      city: supported.city,
      neighborhood: initialData.backendConfirmationFields.neighborhood,
      address: supported.address,
      postalCode: supported.postalCode,
      latitude: supported.latitude,
      longitude: supported.longitude,
      isNegotiable: localOnly.isNegotiable,
      paymentOptions: localOnly.paymentOptions,
      videoLink: localOnly.videoLink,
      propertyTypeOptions: propertyTypes,
    );
  }

  EditPropertyField? validateFields() {
    final errors = EditPropertyValidator.validate(state);
    emit(state.copyWith(hasValidated: true, validationErrors: errors));
    return errors.isEmpty ? null : errors.keys.first;
  }

  Future<void> saveProperty() async {
    if (isClosed ||
        _isSaving ||
        state.saveStatus == EditPropertySaveStatus.saving) {
      return;
    }

    if (state.initialData?.isDemoData == true) {
      emit(
        state.copyWith(
          saveStatus: EditPropertySaveStatus.failed,
          saveErrorMessage: 'المعاينة التجريبية لا تحفظ بيانات العقار',
        ),
      );
      return;
    }

    final errors = EditPropertyValidator.validate(state);
    if (errors.isNotEmpty) {
      emit(
        state.copyWith(
          hasValidated: true,
          validationErrors: errors,
          saveStatus: EditPropertySaveStatus.idle,
          clearSaveError: true,
        ),
      );
      return;
    }

    final repository = _repository;
    final propertyType = state.propertyType;
    final purpose = state.purpose;
    final price = state.price;
    final areaSize = state.areaSize;
    final governorate = state.governorate;
    final city = state.city;
    if (repository == null ||
        propertyType == null ||
        purpose == null ||
        price == null ||
        areaSize == null ||
        governorate == null ||
        city == null) {
      emit(
        state.copyWith(
          saveStatus: EditPropertySaveStatus.failed,
          saveErrorMessage: 'يرجى استكمال بيانات العقار المطلوبة',
        ),
      );
      return;
    }

    final request = EditPropertyUpdateRequestModel(
      title: state.title.trim(),
      description: state.description.trim(),
      propertyTypeId: propertyType.id,
      purpose: purpose,
      price: price,
      currency: state.currency,
      rentPeriod: purpose == PropertyPurpose.rent ? state.rentPeriod : null,
      areaSize: areaSize,
      areaUnit: state.areaUnit,
      bedroomsCount: state.bedroomsCount,
      bathroomsCount: state.bathroomsCount,
      address: state.address.trim(),
      city: city.name,
      state: governorate.name,
      country: state.country,
      postalCode: state.postalCode.trim(),
      latitude: state.latitude,
      longitude: state.longitude,
    );

    _isSaving = true;
    emit(
      state.copyWith(
        saveStatus: EditPropertySaveStatus.saving,
        clearSaveError: true,
      ),
    );
    try {
      await repository.updateProperty(propertyId: propertyId, request: request);
      if (isClosed) return;
      emit(state.copyWith(saveStatus: EditPropertySaveStatus.succeeded));
    } catch (error) {
      if (isClosed) return;
      emit(
        state.copyWith(
          saveStatus: EditPropertySaveStatus.failed,
          saveErrorMessage: _mapErrorMessage(error),
        ),
      );
    } finally {
      _isSaving = false;
    }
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
    final clearedSaveState = updated.copyWith(
      saveStatus: EditPropertySaveStatus.idle,
      clearSaveError: true,
    );
    if (state.hasValidated) {
      final errors = EditPropertyValidator.validate(clearedSaveState);
      emit(
        clearedSaveState.copyWith(hasValidated: true, validationErrors: errors),
      );
      return;
    }

    emit(clearedSaveState);
  }

  String _mapErrorMessage(Object error) {
    final failure = error is Failure ? error : ErrorHandler.handle(error);
    if (failure.code == 'Property.UpdateNotAllowed') {
      return 'لا يمكن تعديل العقارات الموقوفة أو المؤرشفة';
    }
    if (failure.isConnectionError) return 'تعذر الاتصال بالإنترنت';
    return switch (failure.statusCode) {
      401 => 'يرجى تسجيل الدخول ثم المحاولة مرة أخرى',
      403 => 'ليس لديك صلاحية لتعديل هذا العقار',
      422 => 'تعذر حفظ التغييرات، يرجى مراجعة البيانات والمحاولة مرة أخرى',
      _ => 'حدث خطأ أثناء تنفيذ الطلب، حاول مرة أخرى',
    };
  }
}
