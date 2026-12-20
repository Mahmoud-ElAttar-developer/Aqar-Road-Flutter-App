class FormValidators {
  // Prevent creating an instance of this utility class.
  FormValidators._();

  // Checks if the field is empty or contains only spaces.
  static String? validateRequired(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'This field is required.';
    }

    return null;
  }

  // Validates email format.
  static String? validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Email is required.';
    }

    final email = value.trim();

    final emailRegex = RegExp(
      r"^[a-zA-Z0-9.!#$%&'*+/=?^_`{|}~-]+@[a-zA-Z0-9](?:[a-zA-Z0-9-]*[a-zA-Z0-9])?(?:\.[a-zA-Z0-9](?:[a-zA-Z0-9-]*[a-zA-Z0-9])?)+$",
    );

    if (!emailRegex.hasMatch(email)) {
      return 'Please enter a valid email address.';
    }

    return null;
  }

  // Validates password strength.
  static String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password is required.';
    }

    if (value.length < 8) {
      return 'Password must be at least 8 characters.';
    }

    if (!RegExp(r'[A-Z]').hasMatch(value)) {
      return 'Password must contain at least one uppercase letter.';
    }

    if (!RegExp(r'[a-z]').hasMatch(value)) {
      return 'Password must contain at least one lowercase letter.';
    }

    if (!RegExp(r'[0-9]').hasMatch(value)) {
      return 'Password must contain at least one number.';
    }

    if (!RegExp(r'[!@#$%^&*(),.?":{}|<>_\-+=\[\]\\;/~`]').hasMatch(value)) {
      return 'Password must contain at least one special character.';
    }

    return null;
  }

  // Validates Egyptian and international phone numbers.
  static String? validatePhone(String? value, {String countryCode = '+20'}) {
    if (value == null || value.trim().isEmpty) {
      return 'Phone number is required.';
    }

    final phone = value.trim();

    // Remove the country code if it is already included.
    final localPhone = phone.startsWith(countryCode)
        ? phone.substring(countryCode.length)
        : phone;

    // Validate Egyptian mobile numbers.
    if (countryCode == '+20') {
      final normalizedPhone = localPhone.startsWith('0')
          ? localPhone.substring(1)
          : localPhone;

      if (!RegExp(r'^1[0125][0-9]{8}$').hasMatch(normalizedPhone)) {
        return 'Please enter a valid Egyptian phone number.';
      }

      return null;
    }

    // Validate other international phone numbers.
    if (!RegExp(r'^[0-9]{7,14}$').hasMatch(localPhone)) {
      return 'Please enter a valid phone number.';
    }

    return null;
  }

  // Validates a general identity number.
  static String? validateIdentityNumber(
    String? value, {
    int minLength = 5,
    int maxLength = 20,
  }) {
    if (value == null || value.trim().isEmpty) {
      return 'Identity number is required.';
    }

    final identityNumber = value.trim();

    if (identityNumber.length < minLength) {
      return 'Identity number must be at least $minLength characters.';
    }

    if (identityNumber.length > maxLength) {
      return 'Identity number must not exceed $maxLength characters.';
    }

    if (!RegExp(r'^[a-zA-Z0-9]+$').hasMatch(identityNumber)) {
      return 'Identity number can contain only letters and numbers.';
    }

    return null;
  }

  // Checks if confirm password matches the original password.
  static String? validateConfirmPassword(String? value, String password) {
    if (value == null || value.isEmpty) {
      return 'Please confirm your password.';
    }

    if (value != password) {
      return 'Passwords do not match.';
    }

    return null;
  }

  // Checks if the value meets the minimum length.
  static String? validateMinLength(String? value, int minLength) {
    if (value == null || value.length < minLength) {
      return 'Must be at least $minLength characters.';
    }

    return null;
  }

  // Checks if the value exceeds the maximum length.
  static String? validateMaxLength(String? value, int maxLength) {
    if (value != null && value.length > maxLength) {
      return 'Must not exceed $maxLength characters.';
    }

    return null;
  }

  // Checks if the value contains any whitespace.
  static String? validateNoWhitespace(String? value) {
    if (value != null && value.contains(RegExp(r'\s'))) {
      return 'Spaces are not allowed.';
    }

    return null;
  }

  // Validates Egyptian postal code (5 digits).
static String? validateEgyptianPostalCode(String? value) {
  if (value == null || value.trim().isEmpty) {
    return 'الرمز البريدي مطلوب';
  }

  if (!RegExp(r'^[0-9]{5}$').hasMatch(value.trim())) {
    return 'الرمز البريدي يجب أن يتكون من 5 أرقام';
  }

  return null;
}

// Validates a positive numeric value.
static String? validatePositiveNumber(String? value) {
  if (value == null || value.trim().isEmpty) {
    return 'هذا الحقل مطلوب';
  }

  final number = double.tryParse(value.trim());

  if (number == null) {
    return 'أدخل رقمًا صحيحًا';
  }

  if (!number.isFinite || number <= 0) {
    return 'يجب أن تكون القيمة أكبر من صفر';
  }

  return null;
}

// Validates a positive integer.
static String? validatePositiveInteger(String? value) {
  if (value == null || value.trim().isEmpty) {
    return 'هذا الحقل مطلوب';
  }

  final number = int.tryParse(value.trim());

  if (number == null) {
    return 'أدخل عددًا صحيحًا';
  }

  if (number <= 0) {
    return 'يجب أن يكون العدد أكبر من صفر';
  }

  return null;
}

// Validates a non-negative integer (zero is allowed).
static String? validateNonNegativeInteger(String? value) {
  if (value == null || value.trim().isEmpty) {
    return 'هذا الحقل مطلوب';
  }

  final number = int.tryParse(value.trim());

  if (number == null) {
    return 'أدخل عددًا صحيحًا';
  }

  if (number < 0) {
    return 'لا يمكن أن تكون القيمة أقل من صفر';
  }

  return null;
}
}
