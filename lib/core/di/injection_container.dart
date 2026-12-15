import 'package:get_it/get_it.dart';
import 'package:real_estate_app/core/network/app_interceptors.dart';
import 'package:real_estate_app/core/network/dio_client.dart';
import 'package:real_estate_app/features/auth/presentation/view_models/login/login_cubit.dart';
import 'package:real_estate_app/features/auth/presentation/view_models/register/register_cubit.dart';
import 'package:real_estate_app/features/auth/presentation/view_models/verification/verification_cubit.dart';
import 'package:real_estate_app/features/favorites/data/datasources/favorites_local_data_source.dart';
import 'package:real_estate_app/features/favorites/data/repositories/favorites_repository.dart';
import 'package:real_estate_app/features/favorites/presentation/view_models/favorites_cubit.dart';
import 'package:real_estate_app/features/profile/data/datasources/profile_remote_data_source.dart';
import 'package:real_estate_app/features/profile/data/repositories/profile_repository.dart';
import 'package:real_estate_app/features/profile/presentation/view_models/edit_profile/edit_profile_cubit.dart';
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

  // Register Auth Cubits.
  getIt.registerFactory<LoginCubit>(() => LoginCubit());
  getIt.registerFactory<RegisterCubit>(() => RegisterCubit());
  getIt.registerFactoryParam<VerificationCubit, String, void>(
    (phoneNumber, _) => VerificationCubit(phoneNumber: phoneNumber),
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
    // Register Network (DioClient & AppInterceptors).
  getIt.registerLazySingleton<AppInterceptors>(
    () => AppInterceptors(getIt<TokenStorage>()),
  );
  getIt.registerLazySingleton<DioClient>(
    () => DioClient(
      getIt<AppInterceptors>(),
      baseUrl: 'https://afaqrealestate-api.runasp.net',
    ),
  );

  // Register Profile Dependencies.
  getIt.registerLazySingleton<ProfileRemoteDataSource>(
    () => ProfileRemoteDataSource(
      dioClient: getIt<DioClient>(),
      tokenStorage: getIt<TokenStorage>(),
    ),
  );
  getIt.registerLazySingleton<ProfileRepository>(
    () => ProfileRepository(
      remoteDataSource: getIt<ProfileRemoteDataSource>(),
    ),
  );
  getIt.registerFactory<EditProfileCubit>(
    () => EditProfileCubit(repository: getIt<ProfileRepository>()),
  );

}


