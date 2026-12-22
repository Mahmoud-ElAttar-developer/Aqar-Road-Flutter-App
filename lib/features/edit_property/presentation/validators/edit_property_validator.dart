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

    final priceError = FormValidators.validatePositiveNumber(
      state.price?.toString(),
    );
    if (priceError != null) {
      errors[EditPropertyField.price] = priceError;
    }

    if (!EditPropertyValidationRules.currencies.contains(state.currency)) {
      errors[EditPropertyField.currency] = 'اختر العملة';
    }

    final areaError = FormValidators.validatePositiveNumber(
      state.areaSize?.toString(),
    );
    if (areaError != null) {
      errors[EditPropertyField.areaSize] = areaError;
    }

    if (!EditPropertyValidationRules.areaUnits.contains(state.areaUnit)) {
      errors[EditPropertyField.areaUnit] = 'اختر وحدة المساحة';
    }

    final bedroomsError = FormValidators.validatePositiveInteger(
      state.bedroomsCount?.toString(),
    );
    if (bedroomsError != null) {
      errors[EditPropertyField.bedrooms] = bedroomsError;
    }

    final bathroomsError = FormValidators.validatePositiveInteger(
      state.bathroomsCount?.toString(),
    );
    if (bathroomsError != null) {
      errors[EditPropertyField.bathrooms] = bathroomsError;
    }

    _validateRequired(
      errors,
      EditPropertyField.country,
      EditPropertyValidationRules.countries.contains(state.country)
          ? state.country
          : null,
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

    final postalCodeError = FormValidators.validateEgyptianPostalCode(
      state.postalCode,
    );
    if (postalCodeError != null) {
      errors[EditPropertyField.postalCode] = postalCodeError;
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
