import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../localization/language_cubit.dart';
import '../services/token_storage.dart';

final getIt = GetIt.instance;

/// Initializes all application dependencies.
Future<void> setupDependencies() async {
  // Register SharedPreferences.
  final sharedPreferences = await SharedPreferences.getInstance();

  getIt.registerSingleton<SharedPreferences>(sharedPreferences);

  // Register TokenStorage.
  getIt.registerLazySingleton<TokenStorage>(
    () => TokenStorage(getIt<SharedPreferences>()),
  );

  // Register LanguageCubit.
  getIt.registerFactory<LanguageCubit>(() => LanguageCubit());
}
