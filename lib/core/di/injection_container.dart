import 'package:get_it/get_it.dart';
import 'package:real_estate_app/features/auth/presentation/view_models/login/login_cubit.dart';
import 'package:real_estate_app/features/auth/presentation/view_models/register/register_cubit.dart';
import 'package:real_estate_app/features/auth/presentation/view_models/verification/verification_cubit.dart';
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

  // Register Auth Cubits
  getIt.registerFactory<LoginCubit>(() => LoginCubit());
  getIt.registerFactory<RegisterCubit>(() => RegisterCubit());
  getIt.registerFactoryParam<VerificationCubit, String, void>(
        (phoneNumber, _) => VerificationCubit(phoneNumber: phoneNumber),
  );
}
