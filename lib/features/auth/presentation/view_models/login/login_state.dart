enum LoginStatus { initial, loading, success }

class LoginState {
  const LoginState({
    this.status = LoginStatus.initial,
    this.countryCode = '+20',
  });

  final LoginStatus status;
  final String countryCode;

  bool get isLoading => status == LoginStatus.loading;

  LoginState copyWith({LoginStatus? status, String? countryCode}) {
    return LoginState(
      status: status ?? this.status,
      countryCode: countryCode ?? this.countryCode,
    );
  }
}
