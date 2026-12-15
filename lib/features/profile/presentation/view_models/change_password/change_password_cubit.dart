import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:real_estate_app/features/profile/data/repositories/change_password_repository.dart';

import 'change_password_state.dart';

class ChangePasswordCubit extends Cubit<ChangePasswordState> {
  final ChangePasswordRepository repository;

  ChangePasswordCubit({required this.repository})
    : super(const ChangePasswordState());

  final formKey = GlobalKey<FormState>();

  final currentPasswordController = TextEditingController();
  final newPasswordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  Future<void> submit() async {
    if (state.isLoading) return;

    if (formKey.currentState?.validate() != true) return;

    emit(
      state.copyWith(status: ChangePasswordStatus.loading, clearError: true),
    );

    final failure = await repository.changePassword(
      currentPassword: currentPasswordController.text,
      newPassword: newPasswordController.text,
      confirmNewPassword: confirmPasswordController.text,
    );

    if (isClosed) return;

    if (failure != null) {
      emit(
        state.copyWith(
          status: ChangePasswordStatus.failure,
          errorMessage: failure.message,
        ),
      );
      return;
    }

    currentPasswordController.clear();
    newPasswordController.clear();
    confirmPasswordController.clear();

    formKey.currentState?.reset();

    emit(
      state.copyWith(status: ChangePasswordStatus.success, clearError: true),
    );
  }

  @override
  Future<void> close() {
    currentPasswordController.dispose();
    newPasswordController.dispose();
    confirmPasswordController.dispose();

    return super.close();
  }
}
