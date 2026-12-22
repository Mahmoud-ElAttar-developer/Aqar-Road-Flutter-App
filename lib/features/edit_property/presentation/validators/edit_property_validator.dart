import 'package:real_estate_app/core/validators/form_validators.dart';
import 'package:real_estate_app/features/edit_property/presentation/view_models/edit_property/edit_property_state.dart';
import 'package:real_estate_app/features/property/data/models/property_purpose.dart';

class EditPropertyValidationRules {
  const EditPropertyValidationRules._();

  static const countries = ['مصر'];
  static const currencies = ['EGP', 'USD', 'SAR'];
  static const areaUnits = ['SquareMeter', 'SquareFoot', 'Hectare'];
  static const rentPeriods = ['Daily', 'Monthly', 'Yearly'];
}

class EditPropertyValidator {
  const EditPropertyValidator._();

  static Map<EditPropertyField, String> validate(EditPropertyState state) {
    final errors = <EditPropertyField, String>{};

    _validateRequired(
      errors,
      EditPropertyField.title,
      state.title,
      'أدخل عنوان العقار',
    );
    _validateRequired(
      errors,
      EditPropertyField.description,
      state.description,
      'أدخل وصف العقار',
    );
    if (state.propertyType == null) {
      errors[EditPropertyField.propertyType] = 'اختر نوع العقار';
    }
    if (state.purpose != PropertyPurpose.sale &&
        state.purpose != PropertyPurpose.rent) {
      errors[EditPropertyField.purpose] = 'اختر غرض العقار';
    }
    if (state.purpose == PropertyPurpose.rent &&
        !EditPropertyValidationRules.rentPeriods.contains(state.rentPeriod)) {
      errors[EditPropertyField.rentPeriod] = 'اختر مدة الإيجار';
    }

    _addIfError(
      errors,
      EditPropertyField.price,
      FormValidators.validatePositiveNumber(state.price?.toString()),
    );

    if (!EditPropertyValidationRules.currencies.contains(state.currency)) {
      errors[EditPropertyField.currency] = 'اختر العملة';
    }

    _addIfError(
      errors,
      EditPropertyField.areaSize,
      FormValidators.validatePositiveNumber(state.areaSize?.toString()),
    );

    if (!EditPropertyValidationRules.areaUnits.contains(state.areaUnit)) {
      errors[EditPropertyField.areaUnit] = 'اختر وحدة المساحة';
    }

    if (state.allowsRooms) {
      _addIfError(
        errors,
        EditPropertyField.bedrooms,
        FormValidators.validatePositiveInteger(state.bedroomsCount?.toString()),
      );
      _addIfError(
        errors,
        EditPropertyField.bathrooms,
        FormValidators.validatePositiveInteger(
          state.bathroomsCount?.toString(),
        ),
      );
    }

    _validateRequired(
      errors,
      EditPropertyField.country,
      state.country,
      'اختر الدولة',
    );
    if (state.governorate == null) {
      errors[EditPropertyField.governorate] = 'اختر المحافظة';
    }
    if (state.city == null) {
      errors[EditPropertyField.city] = 'اختر المدينة';
    }
    _validateRequired(
      errors,
      EditPropertyField.address,
      state.address,
      'أدخل العنوان بالتفصيل',
    );
    if (state.postalCode.trim().isNotEmpty) {
      _addIfError(
        errors,
        EditPropertyField.postalCode,
        FormValidators.validateEgyptianPostalCode(state.postalCode),
      );
    }

    return errors;
  }

  static int sectionFor(EditPropertyField field) => switch (field) {
    EditPropertyField.title ||
    EditPropertyField.description ||
    EditPropertyField.propertyType ||
    EditPropertyField.purpose => 0,
    EditPropertyField.rentPeriod ||
    EditPropertyField.price ||
    EditPropertyField.currency => 1,
    EditPropertyField.areaSize ||
    EditPropertyField.areaUnit ||
    EditPropertyField.bedrooms ||
    EditPropertyField.bathrooms => 2,
    EditPropertyField.country ||
    EditPropertyField.governorate ||
    EditPropertyField.city ||
    EditPropertyField.address ||
    EditPropertyField.postalCode => 3,
  };

  static void _addIfError(
    Map<EditPropertyField, String> errors,
    EditPropertyField field,
    String? error,
  ) {
    if (error != null) errors[field] = error;
  }

  static void _validateRequired(
    Map<EditPropertyField, String> errors,
    EditPropertyField field,
    String? value,
    String message,
  ) {
    if (FormValidators.validateRequired(value) != null) {
      errors[field] = message;
    }
  }
}
