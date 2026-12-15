import '../../../data/models/auth_response_model.dart';

enum LoginStatus { initial, loading, success, failure }

class LoginState {
  const LoginState({
    this.status = LoginStatus.initial,
    this.authResponse,
    this.errorMessage,
  });

  final LoginStatus status;
  final AuthResponseModel? authResponse;
  final String? errorMessage;

  bool get isLoading => status == LoginStatus.loading;

  LoginState copyWith({
    LoginStatus? status,
    AuthResponseModel? authResponse,
    String? errorMessage,
    bool clearErrorMessage = false,
  }) {
    return LoginState(
      status: status ?? this.status,
      authResponse: authResponse ?? this.authResponse,
      errorMessage: clearErrorMessage
          ? null
          : (errorMessage ?? this.errorMessage),
    );
  }
}
