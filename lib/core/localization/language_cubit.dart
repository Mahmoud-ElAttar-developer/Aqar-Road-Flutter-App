
import 'package:flutter/material.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';

import 'language_state.dart';

class LanguageCubit extends HydratedCubit<LanguageState> {
  LanguageCubit() : super(LanguageState.initial());

  void changeLanguage(String languageCode) {
    if (languageCode != 'ar' && languageCode != 'en') {
      return;
    }

    if (state.locale.languageCode == languageCode) {
      return;
    }

    emit(
      state.copyWith(
        locale: Locale(languageCode),
      ),
    );
  }

  @override
  LanguageState? fromJson(Map<String, dynamic> json) {
    final languageCode = json['languageCode'];

    if (languageCode != 'ar' && languageCode != 'en') {
      return LanguageState.initial();
    }

    return LanguageState(
      locale: Locale(languageCode as String),
    );
  }

  @override
  Map<String, dynamic>? toJson(LanguageState state) {
    return {
      'languageCode': state.locale.languageCode,
    };
  }
}
