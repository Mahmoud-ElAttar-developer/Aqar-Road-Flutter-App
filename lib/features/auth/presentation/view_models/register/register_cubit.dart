import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:real_estate_app/core/errors/error_handler.dart';
import 'package:real_estate_app/core/errors/failures.dart';
import 'package:real_estate_app/core/validators/password_strength.dart';
import 'package:real_estate_app/features/auth/data/models/register_request.dart';
import 'package:real_estate_app/features/auth/data/models/user_role.dart';
import 'package:real_estate_app/features/auth/data/repositories/auth_repository.dart';

import 'register_state.dart';

class RegisterCubit extends Cubit<RegisterState> {
  RegisterCubit({required AuthRepository repository})
    : _repository = repository,
      super(const RegisterState());

  final AuthRepository _repository;

  void changeCountryCode(String countryCode) {
    emit(state.copyWith(countryCode: countryCode));
  }

  void changeRole(UserRole? role) {
    emit(state.copyWith(role: role));
  }

  void onPasswordChanged(String password) {
    emit(
      state.copyWith(
        passwordStrength: PasswordStrengthEvaluator.evaluate(password),
      ),
    );
  }

  void toggleTerms(bool accepted) {
    emit(
      state.copyWith(
        acceptedTerms: accepted,
        showTermsError: accepted ? false : state.showTermsError,
      ),
    );
  }

  Future<void> submit({
    required bool isFormValid,
    required String userName,
    required String firstName,
    required String lastName,
    required String nationalId,
    required String email,
    required String phone,
    required String password,
    required String confirmPassword,
  }) async {
    if (state.isLoading) return;

    if (!state.acceptedTerms) {
      emit(state.copyWith(showTermsError: true));
    }

    final UserRole? role = state.role;

    if (!isFormValid || !state.acceptedTerms || role == null) return;

    emit(state.copyWith(status: RegisterStatus.loading, clearFailure: true));

    final request = RegisterRequest(
      userName: userName.trim(),
      email: email.trim(),
      password: password,
      confirmPassword: confirmPassword,
      firstName: firstName.trim(),
      lastName: lastName.trim(),
      phoneNumber: _fullPhoneNumber(phone),
      nationalId: nationalId.trim(),
      role: role,
    );

    try {
      final response = await _repository.register(request);
      if (isClosed) return;

      emit(
        state.copyWith(
          status: RegisterStatus.success,
          registeredEmail: response.email.isNotEmpty
              ? response.email
              : request.email,
        ),
      );
    } catch (error) {
      if (isClosed) return;

      final Failure failure = error is Failure
          ? error
          : ErrorHandler.handle(error);

      emit(state.copyWith(status: RegisterStatus.failure, failure: failure));
    }
  }

  // Builds the number sent to the API, e.g. 01012345678 -> +201012345678.
  String _fullPhoneNumber(String phone) {
    final String trimmed = phone.trim();

    if (trimmed.startsWith('+')) return trimmed;

    final String local = trimmed.startsWith('0')
        ? trimmed.substring(1)
        : trimmed;

    return '${state.countryCode}$local';
  }
}
