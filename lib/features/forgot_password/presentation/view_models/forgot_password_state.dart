enum RecoveryMethod { email, phone }

class ForgotPasswordState {
  final RecoveryMethod recoveryMethod;
  final String email;
  final String phone;
  final String countryCode;
  final String otp;
  final bool isLoading;
  final bool isOtpVerified;
  final bool isPasswordReset;
  final String? errorMessage;

  const ForgotPasswordState({
    this.recoveryMethod = RecoveryMethod.email,
    this.email = '',
    this.phone = '',
    this.countryCode = '+20',
    this.otp = '',
    this.isLoading = false,
    this.isOtpVerified = false,
    this.isPasswordReset = false,
    this.errorMessage,
  });

  ForgotPasswordState copyWith({
    RecoveryMethod? recoveryMethod,
    String? email,
    String? phone,
    String? countryCode,
    String? otp,
    bool? isLoading,
    bool? isOtpVerified,
    bool? isPasswordReset,
    String? errorMessage,
    bool clearError = false,
  }) {
    return ForgotPasswordState(
      recoveryMethod: recoveryMethod ?? this.recoveryMethod,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      countryCode: countryCode ?? this.countryCode,
      otp: otp ?? this.otp,
      isLoading: isLoading ?? this.isLoading,
      isOtpVerified: isOtpVerified ?? this.isOtpVerified,
      isPasswordReset: isPasswordReset ?? this.isPasswordReset,
      errorMessage: clearError ? null : errorMessage ?? this.errorMessage,
    );
  }
}
