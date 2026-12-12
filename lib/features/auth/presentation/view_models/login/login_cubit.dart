import 'package:flutter_bloc/flutter_bloc.dart';

import 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit() : super(const LoginState());

  void changeCountryCode(String countryCode) {
    emit(state.copyWith(countryCode: countryCode));
  }

  Future<void> login({required String phone, required String password}) async {
    if (state.isLoading) return;

    emit(state.copyWith(status: LoginStatus.loading));

    await Future<void>.delayed(const Duration(seconds: 1));
    if (isClosed) return;

    emit(state.copyWith(status: LoginStatus.success));
  }
}
