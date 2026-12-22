import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:real_estate_app/core/errors/error_handler.dart';
import 'package:real_estate_app/core/errors/failures.dart';
import 'package:real_estate_app/features/auth/data/models/confirm_email_request_model.dart';
import 'package:real_estate_app/features/auth/data/models/resend_confirmation_request_model.dart';
import 'package:real_estate_app/features/auth/data/repositories/auth_repository.dart';

import 'verification_state.dart';

class VerificationCubit extends Cubit<VerificationState> {
  VerificationCubit({required this._repository, required this.email})
    : super(const VerificationState());

  final AuthRepository _repository;
  final String email;

  void onCodeChanged(String code) {
    emit(
      state.copyWith(
        code: code,
        status: state.status == VerificationStatus.failure
            ? VerificationStatus.initial
            : state.status,
        clearFailure: true,
      ),
    );
  }

  Future<void> verify() async {
    if (state.isLoading || !state.isCodeComplete) return;

    emit(
      state.copyWith(status: VerificationStatus.loading, clearFailure: true),
    );

    try {
      await _repository.confirmEmail(
        ConfirmEmailRequestModel(email: email, token: state.code),
      );
      if (isClosed) return;

      emit(state.copyWith(status: VerificationStatus.success));
    } catch (error) {
      if (isClosed) return;

      final Failure failure = error is Failure
          ? error
          : ErrorHandler.handle(error);

      emit(
        state.copyWith(status: VerificationStatus.failure, failure: failure),
      );
    }
  }

  Future<void> resend() async {
    if (state.resendStatus == ResendStatus.loading) return;

    emit(
      state.copyWith(
        resendStatus: ResendStatus.loading,
        clearResendFailure: true,
      ),
    );

    try {
      await _repository.resendConfirmation(
        ResendConfirmationRequestModel(email: email),
      );
      if (isClosed) return;

      emit(state.copyWith(resendStatus: ResendStatus.success));
    } catch (error) {
      if (isClosed) return;

      final Failure failure = error is Failure
          ? error
          : ErrorHandler.handle(error);

      emit(
        state.copyWith(
          resendStatus: ResendStatus.failure,
          resendFailure: failure,
        ),
      );
    }
  }
}
