import 'package:get_it/get_it.dart';
import 'package:real_estate_app/core/constants/api_constants.dart';
import 'package:real_estate_app/core/network/app_interceptors.dart';
import 'package:real_estate_app/core/network/dio_client.dart';
import 'package:real_estate_app/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:real_estate_app/features/auth/data/repositories/auth_repository.dart';
import 'package:real_estate_app/features/auth/presentation/view_models/login/login_cubit.dart';
import 'package:real_estate_app/features/auth/presentation/view_models/register/register_cubit.dart';
import 'package:real_estate_app/features/auth/presentation/view_models/verification/verification_cubit.dart';
import 'package:real_estate_app/features/favorites/data/datasources/favorites_local_data_source.dart';
import 'package:real_estate_app/features/favorites/data/repositories/favorites_repository.dart';
import 'package:real_estate_app/features/favorites/presentation/view_models/favorites_cubit.dart';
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

  // Register Network Dependencies.
  getIt.registerLazySingleton<AppInterceptors>(
    () => AppInterceptors(
      getIt<TokenStorage>(),
      baseUrl: ApiConstants.baseUrl,
    ),
  );

  getIt.registerLazySingleton<DioClient>(
    () => DioClient(
      getIt<AppInterceptors>(),
      baseUrl: ApiConstants.baseUrl,
    ),
  );

  // Register LanguageCubit.
  getIt.registerFactory<LanguageCubit>(() => LanguageCubit());

  // Register Auth Dependencies.
  getIt.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSource(getIt<DioClient>()),
  );

  getIt.registerLazySingleton<AuthRepository>(
    () => AuthRepository(
      remoteDataSource: getIt<AuthRemoteDataSource>(),
      tokenStorage: getIt<TokenStorage>(),
    ),
  );

  // Register Auth Cubits.
  getIt.registerFactory<LoginCubit>(
    () => LoginCubit(authRepository: getIt<AuthRepository>()),
  );
  getIt.registerFactory<RegisterCubit>(() => RegisterCubit());
  // Register the network layer.
  getIt.registerLazySingleton<AppInterceptors>(
        () => AppInterceptors(getIt<TokenStorage>()),
  );

  getIt.registerLazySingleton<DioClient>(
        () => DioClient(getIt<AppInterceptors>(), baseUrl: ApiConstants.baseUrl),
  );

  // Register Auth Dependencies.
  getIt.registerLazySingleton<AuthRemoteDataSource>(
        () => AuthRemoteDataSource(getIt<DioClient>()),
  );

  getIt.registerLazySingleton<AuthRepository>(
        () => AuthRepository(remoteDataSource: getIt<AuthRemoteDataSource>()),
  );

  // Register Auth Cubits.
  getIt.registerFactory<LoginCubit>(() => LoginCubit());
  getIt.registerFactory<RegisterCubit>(
        () => RegisterCubit(repository: getIt<AuthRepository>()),
  );
  getIt.registerFactoryParam<VerificationCubit, String, void>(
        (email, _) => VerificationCubit(
      repository: getIt<AuthRepository>(),
      email: email,
    ),
  );

  // Register Favorites Dependencies.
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
