import 'package:flutter_bloc/flutter_bloc.dart';

import 'verification_state.dart';

class VerificationCubit extends Cubit<VerificationState> {
  VerificationCubit({required this.phoneNumber})
    : super(const VerificationState());

  final String phoneNumber;

  void onCodeChanged(String code) {
    emit(state.copyWith(code: code));
  }

  Future<void> verify() async {
    if (state.isLoading || !state.isCodeComplete) return;

    emit(state.copyWith(status: VerificationStatus.loading));

    await Future<void>.delayed(const Duration(seconds: 1));
    if (isClosed) return;

    emit(state.copyWith(status: VerificationStatus.success));
  }
}
