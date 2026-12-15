import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/errors/failures.dart';
import '../../../../core/validators/form_validators.dart';
import '../../data/repositories/forgot_password_repository.dart';
import 'forgot_password_state.dart';

class ForgotPasswordCubit extends Cubit<ForgotPasswordState> {
  final ForgotPasswordRepository repository;

  Timer? _errorTimer;

  ForgotPasswordCubit({required this.repository})
    : super(const ForgotPasswordState());

  void _clearErrorAfterDelay(String errorMessage) {
    _errorTimer?.cancel();

    _errorTimer = Timer(const Duration(seconds: 4), () {
      if (!isClosed && state.errorMessage == errorMessage) {
        emit(state.copyWith(clearError: true));
      }
    });
  }

  void changeRecoveryMethod(RecoveryMethod method) {
    _errorTimer?.cancel();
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
    emit(state.copyWith(otp: otp, isOtpVerified: false, clearError: true));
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

    if (!RegExp(r'^[0-9]{5}$').hasMatch(value)) {
      return 'Verification code must contain exactly 5 digits.';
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
    _errorTimer?.cancel();
    emit(state.copyWith(isLoading: true, clearError: true));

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

    // Keep the existing phone recovery flow unchanged.
    await Future.delayed(const Duration(milliseconds: 700));

    emit(state.copyWith(isLoading: false));
    return true;
  }

  // Kept for the existing phone verification flow.
  Future<bool> verifyOtp() async {
    if (validateOtp(state.otp) != null) {
      return false;
    }

    emit(state.copyWith(isLoading: true));

    await Future.delayed(const Duration(milliseconds: 500));

    emit(state.copyWith(isLoading: false, isOtpVerified: true));

    return true;
  }

  // The backend validates the OTP together with the new password.
  Future<bool> resetPassword(String newPassword) async {
    _errorTimer?.cancel();
    emit(state.copyWith(isLoading: true, clearError: true));

    final Failure? failure = await repository.resetPassword(
      email: state.email,
      token: state.otp,
      newPassword: newPassword,
    );

    if (failure != null) {
      emit(
        state.copyWith(
          isLoading: false,
          errorMessage: failure.message,
          isPasswordReset: false,
        ),
      );

      _clearErrorAfterDelay(failure.message);

      return false;
    }

    emit(
      state.copyWith(isLoading: false, isPasswordReset: true, clearError: true),
    );

    return true;
  }

  void resetFlow() {
    _errorTimer?.cancel();
    emit(const ForgotPasswordState());
  }

  @override
  Future<void> close() {
    _errorTimer?.cancel();
    return super.close();
  }
}
