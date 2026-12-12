import 'package:real_estate_app/core/validators/password_strength.dart';

enum RegisterStatus { initial, loading, success }

class RegisterState {
  const RegisterState({
    this.status = RegisterStatus.initial,
    this.countryCode = '+20',
    this.passwordStrength = PasswordStrength.none,
    this.acceptedTerms = false,
    this.showTermsError = false,
    this.submittedPhone = '',
  });

  final RegisterStatus status;

  final String countryCode;

  final PasswordStrength passwordStrength;

  final bool acceptedTerms;
  final bool showTermsError;

  final String submittedPhone;

  bool get isLoading => status == RegisterStatus.loading;

  RegisterState copyWith({
    RegisterStatus? status,
    String? countryCode,
    PasswordStrength? passwordStrength,
    bool? acceptedTerms,
    bool? showTermsError,
    String? submittedPhone,
  }) {
    return RegisterState(
      status: status ?? this.status,
      countryCode: countryCode ?? this.countryCode,
      passwordStrength: passwordStrength ?? this.passwordStrength,
      acceptedTerms: acceptedTerms ?? this.acceptedTerms,
      showTermsError: showTermsError ?? this.showTermsError,
      submittedPhone: submittedPhone ?? this.submittedPhone,
    );
  }
}
