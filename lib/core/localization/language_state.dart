
import 'package:flutter/material.dart';

class LanguageState {
  final Locale locale;

  const LanguageState({
    required this.locale,
  });

  factory LanguageState.initial() {
    return const LanguageState(
      locale: Locale('ar'),
    );
  }

  LanguageState copyWith({
    Locale? locale,
  }) {
    return LanguageState(
      locale: locale ?? this.locale,
    );
  }
}
