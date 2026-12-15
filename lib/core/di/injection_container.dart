import 'package:get_it/get_it.dart';
import 'package:real_estate_app/core/network/app_interceptors.dart';
import 'package:real_estate_app/core/network/dio_client.dart';
import 'package:real_estate_app/features/auth/presentation/view_models/login/login_cubit.dart';
import 'package:real_estate_app/features/auth/presentation/view_models/register/register_cubit.dart';
import 'package:real_estate_app/features/auth/presentation/view_models/verification/verification_cubit.dart';
import 'package:real_estate_app/features/favorites/data/datasources/favorites_local_data_source.dart';
import 'package:real_estate_app/features/favorites/data/repositories/favorites_repository.dart';
import 'package:real_estate_app/features/favorites/presentation/view_models/favorites_cubit.dart';
import 'package:real_estate_app/features/forgot_password/data/datasources/forgot_password_remote_data_source.dart';
import 'package:real_estate_app/features/forgot_password/data/repositories/forgot_password_repository.dart';
import 'package:real_estate_app/features/forgot_password/presentation/view_models/forgot_password_cubit.dart';
import 'package:real_estate_app/features/profile/data/datasources/change_password_remote_data_source.dart';
import 'package:real_estate_app/features/profile/data/repositories/change_password_repository.dart';
import 'package:real_estate_app/features/profile/presentation/view_models/change_password/change_password_cubit.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../localization/language_cubit.dart';
import '../services/token_storage.dart';

final getIt = GetIt.instance;

const String apiBaseUrl = 'https://afaqrealestate-api.runasp.net';

/// Initializes all application dependencies.
Future<void> setupDependencies() async {
  final sharedPreferences = await SharedPreferences.getInstance();

  getIt.registerSingleton<SharedPreferences>(sharedPreferences);

  getIt.registerLazySingleton<TokenStorage>(
    () => TokenStorage(getIt<SharedPreferences>()),
  );

  // Network dependencies.
  getIt.registerLazySingleton<AppInterceptors>(
    () => AppInterceptors(getIt<TokenStorage>()),
  );

  getIt.registerLazySingleton<DioClient>(
    () => DioClient(getIt<AppInterceptors>(), baseUrl: apiBaseUrl),
  );

  // Forgot Password dependencies.
  getIt.registerLazySingleton<ForgotPasswordRemoteDataSource>(
    () => ForgotPasswordRemoteDataSource(dioClient: getIt<DioClient>()),
  );

  getIt.registerLazySingleton<ForgotPasswordRepository>(
    () => ForgotPasswordRepository(
      remoteDataSource: getIt<ForgotPasswordRemoteDataSource>(),
    ),
  );

  getIt.registerFactory<ForgotPasswordCubit>(
    () => ForgotPasswordCubit(repository: getIt<ForgotPasswordRepository>()),
  );

  // Change Password dependencies.
  getIt.registerLazySingleton<ChangePasswordRemoteDataSource>(
    () => ChangePasswordRemoteDataSource(dioClient: getIt<DioClient>()),
  );

  getIt.registerLazySingleton<ChangePasswordRepository>(
    () => ChangePasswordRepository(
      remoteDataSource: getIt<ChangePasswordRemoteDataSource>(),
    ),
  );

  getIt.registerFactory<ChangePasswordCubit>(
    () => ChangePasswordCubit(repository: getIt<ChangePasswordRepository>()),
  );

  // Language Cubit.
  getIt.registerFactory<LanguageCubit>(() => LanguageCubit());

  // Auth Cubits.
  getIt.registerFactory<LoginCubit>(() => LoginCubit());
  getIt.registerFactory<RegisterCubit>(() => RegisterCubit());

  getIt.registerFactoryParam<VerificationCubit, String, void>(
    (phoneNumber, _) => VerificationCubit(phoneNumber: phoneNumber),
  );

  // Favorites Dependencies.
  getIt.registerLazySingleton<FavoritesLocalDataSource>(
    () =>
        FavoritesLocalDataSource(sharedPreferences: getIt<SharedPreferences>()),
  );

  getIt.registerLazySingleton<FavoritesRepository>(
    () =>
        FavoritesRepository(localDataSource: getIt<FavoritesLocalDataSource>()),
  );

  getIt.registerFactory<FavoritesCubit>(
    () => FavoritesCubit(repository: getIt<FavoritesRepository>()),
  );
}
