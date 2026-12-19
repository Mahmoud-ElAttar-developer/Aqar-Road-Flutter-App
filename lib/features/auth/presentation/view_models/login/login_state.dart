import '../../../data/models/auth_response_model.dart';

enum LoginStatus { initial, loading, success, failure }

class LoginState {
  const LoginState({
    this.status = LoginStatus.initial,
    this.authResponse,
    this.errorMessage,
    this.emailError,
    this.passwordError,
  });

  final LoginStatus status;
  final AuthResponseModel? authResponse;
  final String? errorMessage;
  final String? emailError;
  final String? passwordError;

  bool get isLoading => status == LoginStatus.loading;

  LoginState copyWith({
    LoginStatus? status,
    AuthResponseModel? authResponse,
    String? errorMessage,
    String? emailError,
    String? passwordError,
    bool clearErrorMessage = false,
    bool clearEmailError = false,
    bool clearPasswordError = false,
  }) {
    return LoginState(
      status: status ?? this.status,
      authResponse: authResponse ?? this.authResponse,
      errorMessage: clearErrorMessage
          ? null
          : (errorMessage ?? this.errorMessage),
      emailError: clearEmailError ? null : (emailError ?? this.emailError),
      passwordError: clearPasswordError
          ? null
          : (passwordError ?? this.passwordError),
    );
  }
}
