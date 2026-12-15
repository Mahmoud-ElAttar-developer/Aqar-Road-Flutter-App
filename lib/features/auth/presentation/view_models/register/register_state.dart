import 'package:real_estate_app/core/errors/failures.dart';
import 'package:real_estate_app/core/validators/password_strength.dart';
import 'package:real_estate_app/features/auth/data/models/user_role.dart';

enum RegisterStatus { initial, loading, success, failure }

class RegisterState {
  const RegisterState({
    this.status = RegisterStatus.initial,
    this.countryCode = '+20',
    this.passwordStrength = PasswordStrength.none,
    this.role,
    this.acceptedTerms = false,
    this.showTermsError = false,
    this.registeredEmail = '',
    this.failure,
  });

  final RegisterStatus status;
  final String countryCode;
  final PasswordStrength passwordStrength;
  final UserRole? role;
  final bool acceptedTerms;
  final bool showTermsError;
  final String registeredEmail;
  final Failure? failure;

  bool get isLoading => status == RegisterStatus.loading;

  RegisterState copyWith({
    RegisterStatus? status,
    String? countryCode,
    PasswordStrength? passwordStrength,
    UserRole? role,
    bool? acceptedTerms,
    bool? showTermsError,
    String? registeredEmail,
    Failure? failure,
    bool clearFailure = false,
  }) {
    return RegisterState(
      status: status ?? this.status,
      countryCode: countryCode ?? this.countryCode,
      passwordStrength: passwordStrength ?? this.passwordStrength,
      role: role ?? this.role,
      acceptedTerms: acceptedTerms ?? this.acceptedTerms,
      showTermsError: showTermsError ?? this.showTermsError,
      registeredEmail: registeredEmail ?? this.registeredEmail,
      failure: clearFailure ? null : (failure ?? this.failure),
    );
  }
}
