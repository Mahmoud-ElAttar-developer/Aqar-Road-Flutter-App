import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/errors/failures.dart';
import '../../../../core/validators/form_validators.dart';
import '../../data/repositories/forgot_password_repository.dart';
import 'forgot_password_state.dart';

class ForgotPasswordCubit extends Cubit<ForgotPasswordState> {
  final ForgotPasswordRepository repository;

  ForgotPasswordCubit({required this.repository})
    : super(const ForgotPasswordState());

  void changeRecoveryMethod(RecoveryMethod method) {
    emit(state.copyWith(recoveryMethod: method, clearError: true));
  }

  void updateEmail(String email) {
    emit(state.copyWith(email: email.trim(), clearError: true));
  }

  void updatePhone(String phone) {
    emit(state.copyWith(phone: phone));
  }

  void updateCountryCode(String code) {
    emit(state.copyWith(countryCode: code));
  }

  void updateOtp(String otp) {
    emit(state.copyWith(otp: otp, isOtpVerified: false));
  }

  String? validateEmail(String? value) {
    return FormValidators.validateEmail(value);
  }

  String? validatePhone(String? value) {
    return FormValidators.validatePhone(value, countryCode: state.countryCode);
  }

  String? validateOtp(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter the verification code.';
    }

    if (value.length != 5) {
      return 'Verification code must contain 5 digits.';
    }

    return null;
  }

  String? validatePassword(String? value) {
    return FormValidators.validatePassword(value);
  }

  String? validateConfirmPassword(String? value, String password) {
    return FormValidators.validateConfirmPassword(value, password);
  }

  Future<bool> requestRecovery() async {
    emit(state.copyWith(isLoading: true, clearError: true));

    // Email recovery uses the backend API.
    if (state.recoveryMethod == RecoveryMethod.email) {
      final Failure? failure = await repository.requestPasswordReset(
        state.email,
      );

      if (failure != null) {
        emit(state.copyWith(isLoading: false, errorMessage: failure.message));

        return false;
      }

      emit(state.copyWith(isLoading: false));
      return true;
    }

    // Keep the existing phone recovery flow unchanged for now.
    await Future.delayed(const Duration(milliseconds: 700));

    emit(state.copyWith(isLoading: false));
    return true;
  }

  Future<bool> verifyOtp() async {
    if (validateOtp(state.otp) != null) {
      return false;
    }

    emit(state.copyWith(isLoading: true));

    // Any 5-digit code is accepted until API integration.
    await Future.delayed(const Duration(milliseconds: 500));

    emit(state.copyWith(isLoading: false, isOtpVerified: true));

    return true;
  }

  Future<void> resetPassword() async {
    emit(state.copyWith(isLoading: true));

    // Replace with API integration later.
    await Future.delayed(const Duration(milliseconds: 700));

    emit(state.copyWith(isLoading: false, isPasswordReset: true));
  }

  void resetFlow() {
    emit(const ForgotPasswordState());
  }
}
