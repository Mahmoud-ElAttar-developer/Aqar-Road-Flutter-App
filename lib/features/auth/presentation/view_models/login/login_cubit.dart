import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/errors/error_handler.dart';
import '../../../data/repositories/auth_repository.dart';
import 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit({required this.authRepository}) : super(const LoginState());

  final AuthRepository authRepository;

  Future<void> login({required String email, required String password}) async {
    if (state.isLoading) return;

    emit(state.copyWith(status: LoginStatus.loading, clearErrorMessage: true));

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
        ),
      );
    } catch (error) {
      if (isClosed) return;

      final failure = ErrorHandler.handle(error);
      emit(
        state.copyWith(
          status: LoginStatus.failure,
          errorMessage: failure.message,
        ),
      );
    }
  }
}
