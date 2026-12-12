import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'change_password_state.dart';

class ChangePasswordCubit extends Cubit<ChangePasswordState> {
  ChangePasswordCubit() : super(const ChangePasswordState());

  final formKey = GlobalKey<FormState>();
  final newPasswordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  void submit() {
    if (state.isVerifying) return;
    if (formKey.currentState?.validate() != true) return;

    emit(state.copyWith(status: ChangePasswordStatus.verifying));
  }

  void finishVerification({required bool verified}) {
    if (isClosed) return;

    emit(
      state.copyWith(
        status: verified
            ? ChangePasswordStatus.success
            : ChangePasswordStatus.initial,
      ),
    );
  }

  @override
  Future<void> close() {
    newPasswordController.dispose();
    confirmPasswordController.dispose();
    return super.close();
  }
}
