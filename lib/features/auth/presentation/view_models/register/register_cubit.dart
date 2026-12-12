import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:real_estate_app/core/validators/password_strength.dart';

import 'register_state.dart';

class RegisterCubit extends Cubit<RegisterState> {
  RegisterCubit() : super(const RegisterState());

  void changeCountryCode(String countryCode) {
    emit(state.copyWith(countryCode: countryCode));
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
    required String phone,
  }) async {
    if (state.isLoading) return;

    if (!state.acceptedTerms) {
      emit(state.copyWith(showTermsError: true));
    }

    if (!isFormValid || !state.acceptedTerms) return;

    emit(state.copyWith(status: RegisterStatus.loading));

    await Future<void>.delayed(const Duration(seconds: 1));
    if (isClosed) return;

    emit(
      state.copyWith(
        status: RegisterStatus.success,
        submittedPhone: _fullPhoneNumber(phone),
      ),
    );
  }

  String _fullPhoneNumber(String phone) {
    final String trimmed = phone.trim();

    if (trimmed.startsWith('+')) return trimmed;

    final String local = trimmed.startsWith('0') ? trimmed.substring(1) : trimmed;

    return '${state.countryCode}$local';
  }
}
