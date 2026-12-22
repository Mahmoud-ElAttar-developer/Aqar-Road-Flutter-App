import 'package:real_estate_app/core/validators/form_validators.dart';
import 'package:real_estate_app/l10n/app_localizations.dart';

class LocalizedValidators {
  const LocalizedValidators(this.appLocalization);

  final AppLocalizations appLocalization;

  bool _isEmpty(String? value) => value == null || value.trim().isEmpty;

  String? required(String? value) {
    return FormValidators.validateRequired(value) == null
        ? null
        : appLocalization.requiredField;
  }

  String? phone(String? value, String countryCode) {
    if (_isEmpty(value)) return appLocalization.requiredField;

    return FormValidators.validatePhone(value, countryCode: countryCode) == null
        ? null
        : appLocalization.invalidPhoneNumber;
  }

  String? email(String? value) {
    if (_isEmpty(value)) return appLocalization.requiredField;

    return FormValidators.validateEmail(value) == null
        ? null
        : appLocalization.invalidEmail;
  }

  String? nationalId(String? value) {
    if (_isEmpty(value)) return appLocalization.requiredField;

    final isValid =
        FormValidators.validateIdentityNumber(
              value,
              minLength: 14,
              maxLength: 14,
            ) ==
            null &&
        RegExp(r'^[0-9]{14}$').hasMatch(value!.trim());

    return isValid ? null : appLocalization.invalidNationalId;
  }

  String? newPassword(String? value) {
    if (value == null || value.isEmpty) return appLocalization.requiredField;

    return FormValidators.validatePassword(value) == null
        ? null
        : appLocalization.passwordRequirementsNotMet;
  }

  String? confirmPassword(String? value, String password) {
    if (value == null || value.isEmpty) return appLocalization.requiredField;

    return FormValidators.validateConfirmPassword(value, password) == null
        ? null
        : appLocalization.passwordsDoNotMatch;
  }
}
