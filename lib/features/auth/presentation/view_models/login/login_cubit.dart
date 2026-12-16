import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/errors/error_handler.dart';
import '../../../data/repositories/auth_repository.dart';
import 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit({required this.authRepository}) : super(const LoginState());

  final AuthRepository authRepository;

  Future<void> login({required String email, required String password}) async {
    if (state.isLoading) return;

    emit(
      state.copyWith(
        status: LoginStatus.loading,
        clearErrorMessage: true,
        clearEmailError: true,
        clearPasswordError: true,
      ),
    );

    try {
      final response = await authRepository.login(
        email: email.trim(),
        password: password,
      );

      if (isClosed) return;

      emit(
        state.copyWith(
          status: LoginStatus.success,
          authResponse: response,
          clearErrorMessage: true,
          clearEmailError: true,
          clearPasswordError: true,
        ),
      );
    } catch (error) {
      if (isClosed) return;

      final failure = ErrorHandler.handle(error);

      // The API cannot identify which credential is incorrect.
      if (failure.code == 'Auth.InvalidCredentials') {
        emit(
          state.copyWith(
            status: LoginStatus.failure,
            emailError: failure.serverMessage ?? 'Invalid email or password.',
            passwordError:
                failure.serverMessage ?? 'Invalid email or password.',
            clearErrorMessage: true,
          ),
        );
        return;
      }

      // Handle field-specific validation errors returned by the API.
      String? emailError;
      String? passwordError;

      for (final entry in failure.fieldErrors.entries) {
        final key = entry.key.toLowerCase();
        final message = entry.value.join('\n');

        if (key.contains('email')) {
          emailError = message;
        } else if (key.contains('password')) {
          passwordError = message;
        }
      }

      final hasFieldErrors = emailError != null || passwordError != null;

      emit(
        state.copyWith(
          status: LoginStatus.failure,
          emailError: emailError,
          passwordError: passwordError,
          errorMessage: hasFieldErrors ? null : failure.message,
          clearEmailError: emailError == null,
          clearPasswordError: passwordError == null,
        ),
      );
    }
  }

  void clearEmailError() {
    if (state.emailError == null) return;

    emit(state.copyWith(clearEmailError: true));
  }

  void clearPasswordError() {
    if (state.passwordError == null) return;

    emit(state.copyWith(clearPasswordError: true));
  }
}
