import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:real_estate_app/core/errors/error_handler.dart';
import 'package:real_estate_app/core/errors/failures.dart';
import 'package:real_estate_app/features/edit_property/data/repositories/edit_property_repository.dart';
import 'package:real_estate_app/features/edit_property/presentation/models/edit_property_details_mapper.dart';
import 'package:real_estate_app/features/edit_property/presentation/models/edit_property_server_image.dart';
import 'package:real_estate_app/features/edit_property/presentation/validators/edit_property_validator.dart';
import 'package:real_estate_app/features/edit_property/presentation/view_models/edit_basic_info/edit_basic_info_state.dart';
import 'package:real_estate_app/features/edit_property/presentation/view_models/edit_details/edit_details_state.dart';
import 'package:real_estate_app/features/edit_property/presentation/view_models/edit_location/edit_location_state.dart';
import 'package:real_estate_app/features/edit_property/presentation/view_models/edit_pricing/edit_pricing_state.dart';
import 'package:real_estate_app/features/edit_property/presentation/view_models/edit_property/edit_property_state.dart';
import 'package:real_estate_app/features/edit_property/presentation/view_models/edit_property_demo_data.dart';
import 'package:real_estate_app/features/home/data/models/property_card_model.dart';
import 'package:real_estate_app/features/property/data/models/property_purpose.dart';

class EditPropertyCubit extends Cubit<EditPropertyState> {
  EditPropertyCubit({
    required this.propertyId,
    required this._repository,
    this.property,
    this._isDemoData = false,
  }) : super(const EditPropertyState());

  final String propertyId;
  final EditPropertyRepository? _repository;
  final PropertyCardModel? property;
  final bool _isDemoData;
  bool _isSaving = false;

  Future<void> loadProperty() async {
    if (isClosed) return;
    final nextRevision = state.loadRevision + 1;

    if (_isDemoData) {
      emit(
        EditPropertyDemoData.loadedStateFor(
          property,
          isDemoData: true,
        ).copyWith(loadRevision: nextRevision),
      );
      return;
    }

    emit(
      state.copyWith(
        status: EditPropertyStatus.loading,
        clearLoadError: true,
        saveStatus: EditPropertySaveStatus.idle,
        clearSaveError: true,
      ),
    );

    final repository = _repository;
    final trimmedId = propertyId.trim();
    if (repository == null || trimmedId.isEmpty) {
      emit(
        state.copyWith(
          status: EditPropertyStatus.loadFailure,
          loadErrorMessage: 'تعذر تحميل بيانات العقار',
        ),
      );
      return;
    }

    try {
      final (details, propertyTypes) = await (
        repository.getPropertyDetails(trimmedId),
        repository.getActivePropertyTypes(),
      ).wait;
      if (isClosed) return;
      emit(
        EditPropertyDetailsMapper.toLoadedState(
          details: details,
          propertyTypeOptions: propertyTypes,
        ).copyWith(loadRevision: nextRevision),
      );
    } catch (error) {
      if (isClosed) return;
      emit(
        state.copyWith(
          status: EditPropertyStatus.loadFailure,
          loadErrorMessage: _mapLoadErrorMessage(error),
        ),
      );
    }
  }

  EditPropertyField? validateFields({
    EditBasicInfoState? basicInfo,
    EditPricingState? pricing,
    EditDetailsState? details,
    EditLocationState? location,
  }) {
    final target = _mergeSections(
      basicInfo: basicInfo,
      pricing: pricing,
      details: details,
      location: location,
    );
    final errors = EditPropertyValidator.validate(target);
    emit(target.copyWith(hasValidated: true, validationErrors: errors));
    return errors.isEmpty ? null : errors.keys.first;
  }

  void syncFromSections({
    required EditBasicInfoState basicInfo,
    required EditPricingState pricing,
    required EditDetailsState details,
    required EditLocationState location,
  }) {
    if (isClosed) return;
    final target = _mergeSections(
      basicInfo: basicInfo,
      pricing: pricing,
      details: details,
      location: location,
    ).copyWith(saveStatus: EditPropertySaveStatus.idle, clearSaveError: true);

    if (!state.hasValidated) {
      emit(target);
      return;
    }
    final errors = EditPropertyValidator.validate(target);
    emit(
      target.copyWith(
        validationErrors: mapEquals(state.validationErrors, errors)
            ? state.validationErrors
            : errors,
      ),
    );
  }

  void syncServerImages(List<EditPropertyServerImage> images) {
    if (isClosed) return;
    final primary = images.where((image) => image.isPrimary).firstOrNull;
    emit(
      state.copyWith(
        serverImages: List<EditPropertyServerImage>.unmodifiable(images),
        summary: state.summary?.copyWith(
          imageUrl: primary?.url ?? images.firstOrNull?.url ?? '',
        ),
      ),
    );
  }

  Future<void> saveProperty({
    EditBasicInfoState? basicInfo,
    EditPricingState? pricing,
    EditDetailsState? details,
    EditLocationState? location,
  }) async {
    if (isClosed ||
        _isSaving ||
        state.saveStatus == EditPropertySaveStatus.saving) {
      return;
    }

    final target = _mergeSections(
      basicInfo: basicInfo,
      pricing: pricing,
      details: details,
      location: location,
    );
    if (_isDemoData || target.summary?.isDemoData == true) {
      _emitSaveFailure(target, 'المعاينة التجريبية لا تحفظ بيانات العقار');
      return;
    }

    final errors = EditPropertyValidator.validate(target);
    if (errors.isNotEmpty) {
      emit(
        target.copyWith(
          hasValidated: true,
          validationErrors: errors,
          saveStatus: EditPropertySaveStatus.idle,
          clearSaveError: true,
        ),
      );
      return;
    }

    final repository = _repository;
    final trimmedId = propertyId.trim();
    if (repository == null || trimmedId.isEmpty) {
      _emitSaveFailure(target, 'تعذر حفظ التغييرات، يرجى المحاولة مرة أخرى');
      return;
    }

    _isSaving = true;
    emit(
      target.copyWith(
        saveStatus: EditPropertySaveStatus.saving,
        clearSaveError: true,
      ),
    );

    try {
      await repository.updateProperty(
        propertyId: trimmedId,
        request: EditPropertyDetailsMapper.toUpdateRequest(target),
      );
      if (isClosed) return;
      emit(
        target.copyWith(
          summary: target.summary?.copyWith(
            title: target.title.trim(),
            propertyType: target.propertyType?.name,
            purpose: target.purpose?.value,
          ),
          clearRentPeriod: target.purpose != PropertyPurpose.rent,
          saveStatus: EditPropertySaveStatus.succeeded,
          clearSaveError: true,
        ),
      );
    } catch (error) {
      if (!isClosed) _emitSaveFailure(target, _mapSaveErrorMessage(error));
    } finally {
      _isSaving = false;
    }
  }

  void _emitSaveFailure(EditPropertyState target, String message) => emit(
    target.copyWith(
      saveStatus: EditPropertySaveStatus.failed,
      saveErrorMessage: message,
    ),
  );

  EditPropertyState _mergeSections({
    EditBasicInfoState? basicInfo,
    EditPricingState? pricing,
    EditDetailsState? details,
    EditLocationState? location,
  }) => state.withSections(
    basicInfo: basicInfo,
    pricing: pricing,
    details: details,
    location: location,
  );

  List<Object> _extractLoadErrors(Object error) {
    if (error is ParallelWaitError) {
      final errors = error.errors;
      if (errors is (AsyncError?, AsyncError?)) {
        return [
          if (errors.$1 case final e1?) e1.error,
          if (errors.$2 case final e2?) e2.error,
        ];
      }
      if (errors is Iterable<AsyncError?>) {
        return [
          for (final item in errors)
            if (item != null) item.error,
        ];
      }
    }
    return [error];
  }

  String _mapLoadErrorMessage(Object error) {
    final failures = [
      for (final item in _extractLoadErrors(error))
        item is Failure ? item : ErrorHandler.handle(item),
    ];
    if (failures.any((failure) => failure.isConnectionError)) {
      return 'تعذر الاتصال بالإنترنت';
    }
    for (final failure in failures) {
      final message = _commonStatusMessage(
        failure.statusCode,
        forbidden: 'ليس لديك صلاحية لعرض بيانات هذا العقار',
      );
      if (message != null) return message;
    }
    return 'تعذر تحميل بيانات العقار، حاول مرة أخرى';
  }

  String _mapSaveErrorMessage(Object error) {
    final failure = error is Failure ? error : ErrorHandler.handle(error);
    if (failure.code == 'Property.UpdateNotAllowed') {
      return 'لا يمكن تعديل العقارات الموقوفة أو المؤرشفة';
    }
    if (failure.code == 'PropertyType.RoomsNotAllowed') {
      return 'نوع العقار المختار لا يسمح بإدخال عدد غرف النوم أو الحمامات';
    }
    if (failure.isConnectionError) return 'تعذر الاتصال بالإنترنت';

    return _commonStatusMessage(
          failure.statusCode,
          forbidden: 'ليس لديك صلاحية لتعديل هذا العقار',
        ) ??
        switch (failure.statusCode) {
          400 =>
            _extractServerError(failure) ??
                'بيانات التعديل غير صالحة، يرجى مراجعتها والمحاولة مرة أخرى',
          422 =>
            _extractServerError(failure) ??
                'تعذر حفظ التغييرات، يرجى مراجعة البيانات والمحاولة مرة أخرى',
          _ => 'حدث خطأ أثناء تنفيذ الطلب، حاول مرة أخرى',
        };
  }

  String? _commonStatusMessage(int? code, {required String forbidden}) =>
      switch (code) {
        401 => 'يرجى تسجيل الدخول ثم المحاولة مرة أخرى',
        403 => forbidden,
        404 => 'العقار غير موجود أو تعذر العثور عليه',
        _ => null,
      };

  String? _extractServerError(Failure failure) {
    for (final messages in failure.fieldErrors.values) {
      for (final message in messages) {
        if (message.trim().isNotEmpty) return message.trim();
      }
    }
    final serverMessage = failure.serverMessage?.trim();
    return serverMessage != null && serverMessage.isNotEmpty
        ? serverMessage
        : null;
  }
}
