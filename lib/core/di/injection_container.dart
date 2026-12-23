import 'package:get_it/get_it.dart';
import 'package:real_estate_app/features/add_property/data/datasources/add_property_remote_data_source.dart';
import 'package:real_estate_app/features/add_property/data/repositories/add_property_repository.dart';
import 'package:real_estate_app/features/add_property/data/repositories/add_property_repository_impl.dart';
import 'package:real_estate_app/features/add_property/data/repositories/owner_properties_repository.dart';
import 'package:real_estate_app/features/add_property/presentation/view_models/basic_info/basic_info_cubit.dart';
import 'package:real_estate_app/features/add_property/presentation/view_models/owner_properties/owner_properties_cubit.dart';
import 'package:real_estate_app/features/add_property/presentation/view_models/property_details/property_details_cubit.dart';
import 'package:real_estate_app/features/add_property/presentation/view_models/property_media/property_media_cubit.dart';
import 'package:real_estate_app/features/add_property/presentation/view_models/property_pricing/property_pricing_cubit.dart';
import 'package:real_estate_app/features/add_property/presentation/view_models/add_property/add_property_cubit.dart';
import 'package:real_estate_app/features/add_property/presentation/view_models/property_location/property_location_cubit.dart';
import 'package:real_estate_app/features/edit_property/data/datasources/edit_property_remote_data_source.dart';
import 'package:real_estate_app/features/edit_property/data/repositories/edit_property_repository.dart';
import 'package:real_estate_app/features/edit_property/data/repositories/edit_property_repository_impl.dart';
import 'package:real_estate_app/features/notifications/data/datasources/notifications_remote_data_source.dart';
import 'package:real_estate_app/features/notifications/data/repositories/notifications_repository.dart';
import 'package:real_estate_app/features/notifications/presentation/view_models/cubit/notifications_cubit.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:real_estate_app/core/services/auth_session_manager.dart';

import '../../features/favorites/data/datasources/favorites_remote_data_source.dart';

import 'package:real_estate_app/core/constants/api_constants.dart';
import 'package:real_estate_app/core/network/app_interceptors.dart';
import 'package:real_estate_app/core/network/dio_client.dart';
import 'package:real_estate_app/core/services/token_storage.dart';

import 'package:real_estate_app/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:real_estate_app/features/auth/data/repositories/auth_repository.dart';
import 'package:real_estate_app/features/auth/presentation/view_models/login/login_cubit.dart';
import 'package:real_estate_app/features/auth/presentation/view_models/register/register_cubit.dart';
import 'package:real_estate_app/features/auth/presentation/view_models/verification/verification_cubit.dart';

import 'package:real_estate_app/features/favorites/data/repositories/favorites_repository.dart';
import 'package:real_estate_app/features/favorites/presentation/view_models/favorites_cubit.dart';

import 'package:real_estate_app/features/forgot_password/data/datasources/forgot_password_remote_data_source.dart';
import 'package:real_estate_app/features/forgot_password/data/repositories/forgot_password_repository.dart';
import 'package:real_estate_app/features/forgot_password/presentation/view_models/forgot_password_cubit.dart';

import 'package:real_estate_app/features/home/data/datasources/home_remote_data_source.dart';
import 'package:real_estate_app/features/home/data/repositories/home_repository.dart';
import 'package:real_estate_app/features/home/presentation/view_models/home_cubit.dart';

import 'package:real_estate_app/features/profile/data/datasources/change_password_remote_data_source.dart';
import 'package:real_estate_app/features/profile/data/repositories/change_password_repository.dart';
import 'package:real_estate_app/features/profile/presentation/view_models/change_password/change_password_cubit.dart';
import 'package:real_estate_app/features/profile/data/datasources/profile_remote_data_source.dart';
import 'package:real_estate_app/features/profile/data/repositories/profile_repository.dart';
import 'package:real_estate_app/features/profile/presentation/view_models/edit_profile/edit_profile_cubit.dart';
import 'package:real_estate_app/features/property/data/datasources/property_remote_data_source.dart';
import 'package:real_estate_app/features/property/data/repositories/property_repository.dart';
import 'package:real_estate_app/features/property/presentation/view_models/property_details_cubit.dart'
    as property_feature;

import 'package:real_estate_app/features/search/data/datasources/search_remote_data_source.dart';
import 'package:real_estate_app/features/search/data/repositories/search_repository.dart';
import 'package:real_estate_app/features/search/presentation/view_models/search_cubit.dart';

import 'package:real_estate_app/features/appointments/data/datasources/appointment_remote_data_source.dart';
import 'package:real_estate_app/features/appointments/data/repositories/appointment_repository.dart';
import 'package:real_estate_app/features/appointments/presentation/view_models/appointment_cubit.dart';

import 'package:real_estate_app/features/appointments/data/models/appointment_model.dart';
import 'package:real_estate_app/features/appointments/presentation/view_models/appointment_details_cubit.dart';

import 'package:real_estate_app/features/property/data/datasources/property_remote_data_source.dart';
import 'package:real_estate_app/features/property/data/repositories/property_repository.dart';
import 'package:real_estate_app/features/property/presentation/view_models/property_details_cubit.dart'
    as property;

import 'package:real_estate_app/features/add_property/presentation/view_models/property_details/property_details_cubit.dart'
    as add_property;

import '../localization/language_cubit.dart';

final getIt = GetIt.instance;

/// Initializes all application dependencies.
Future<void> setupDependencies() async {
  final sharedPreferences = await SharedPreferences.getInstance();

  getIt.registerSingleton<SharedPreferences>(sharedPreferences);

  // Token Storage
  getIt.registerLazySingleton<TokenStorage>(
    () => TokenStorage(getIt<SharedPreferences>()),
  );

  // Authentication Session
  getIt.registerLazySingleton<AuthSessionManager>(() => AuthSessionManager());

  // Network Dependencies
  getIt.registerLazySingleton<AppInterceptors>(
    () => AppInterceptors(
      getIt<TokenStorage>(),
      getIt<AuthSessionManager>(),
      baseUrl: ApiConstants.baseUrl,
    ),
  );

  getIt.registerLazySingleton<DioClient>(
    () => DioClient(getIt<AppInterceptors>(), baseUrl: ApiConstants.baseUrl),
  );

  // Language
  getIt.registerFactory<LanguageCubit>(() => LanguageCubit());

  // Auth Dependencies
  getIt.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSource(getIt<DioClient>()),
  );

  getIt.registerLazySingleton<AuthRepository>(
    () => AuthRepository(
      remoteDataSource: getIt<AuthRemoteDataSource>(),
      tokenStorage: getIt<TokenStorage>(),
    ),
  );

  // Auth Cubits
  getIt.registerFactory<LoginCubit>(
    () => LoginCubit(authRepository: getIt<AuthRepository>()),
  );

  getIt.registerFactory<RegisterCubit>(
    () => RegisterCubit(repository: getIt<AuthRepository>()),
  );

  getIt.registerFactoryParam<VerificationCubit, String, void>(
    (email, _) =>
        VerificationCubit(repository: getIt<AuthRepository>(), email: email),
  );

  // Forgot Password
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

  // Change Password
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

  // Favorites
  getIt.registerLazySingleton<FavoritesRemoteDataSource>(
    () => FavoritesRemoteDataSource(dioClient: getIt<DioClient>()),
  );

  getIt.registerLazySingleton<FavoritesRepository>(
    () => FavoritesRepository(
      remoteDataSource: getIt<FavoritesRemoteDataSource>(),
    ),
  );

  getIt.registerFactory<FavoritesCubit>(
    () => FavoritesCubit(repository: getIt<FavoritesRepository>()),
  );

  // Profile
  getIt.registerLazySingleton<ProfileRemoteDataSource>(
    () => ProfileRemoteDataSource(
      dioClient: getIt<DioClient>(),
      tokenStorage: getIt<TokenStorage>(),
    ),
  );

  getIt.registerLazySingleton<ProfileRepository>(
    () => ProfileRepository(remoteDataSource: getIt<ProfileRemoteDataSource>()),
  );

  getIt.registerFactory<EditProfileCubit>(
    () => EditProfileCubit(repository: getIt<ProfileRepository>()),
  );

  // Notifications
  getIt.registerLazySingleton<NotificationsRemoteDataSource>(
    () => NotificationsRemoteDataSource(getIt<DioClient>()),
  );

  getIt.registerLazySingleton<NotificationsRepository>(
    () => NotificationsRepository(getIt<NotificationsRemoteDataSource>()),
  );

  getIt.registerFactory<NotificationsCubit>(
    () => NotificationsCubit(getIt<NotificationsRepository>()),
  );

  // Appointments
  getIt.registerLazySingleton<AppointmentRemoteDataSource>(
    () => AppointmentRemoteDataSource(dio: getIt<DioClient>()),
  );

  getIt.registerLazySingleton<AppointmentRepository>(
    () => AppointmentRepository(
      remoteDataSource: getIt<AppointmentRemoteDataSource>(),
    ),
  );

  getIt.registerFactory<AppointmentCubit>(
    () => AppointmentCubit(repository: getIt<AppointmentRepository>()),
  );

  getIt.registerFactoryParam<AppointmentDetailsCubit, AppointmentModel, void>(
    (appointment, _) => AppointmentDetailsCubit(
      repository: getIt<AppointmentRepository>(),
      profileRepository: getIt<ProfileRepository>(),
      appointment: appointment,
    ),
  );

  // Home
  getIt.registerLazySingleton<HomeRemoteDataSource>(
    () => HomeRemoteDataSource(getIt<DioClient>()),
  );

  getIt.registerLazySingleton<HomeRepository>(
    () => HomeRepository(remoteDataSource: getIt<HomeRemoteDataSource>()),
  );

  getIt.registerFactory<HomeCubit>(
    () => HomeCubit(homeRepository: getIt<HomeRepository>()),
  );

  // Search
  getIt.registerLazySingleton<SearchRemoteDataSource>(
    () => SearchRemoteDataSource(getIt<DioClient>()),
  );

  getIt.registerLazySingleton<SearchRepository>(
    () => SearchRepository(remoteDataSource: getIt<SearchRemoteDataSource>()),
  );

  getIt.registerFactory<SearchCubit>(
    () => SearchCubit(getIt<SearchRepository>()),
  );

  // Property details
  getIt.registerLazySingleton<PropertyRemoteDataSource>(
    () => PropertyRemoteDataSource(getIt<DioClient>()),
  );
  getIt.registerLazySingleton<PropertyRepository>(
    () =>
        PropertyRepository(remoteDataSource: getIt<PropertyRemoteDataSource>()),
  );
  getIt.registerFactory<property_feature.PropertyDetailsCubit>(
    () => property_feature.PropertyDetailsCubit(
      propertyRepository: getIt<PropertyRepository>(),
    ),
  );

  // Property Details
  getIt.registerLazySingleton<PropertyRemoteDataSource>(
    () => PropertyRemoteDataSource(getIt<DioClient>()),
  );

  getIt.registerLazySingleton<PropertyRepository>(
    () =>
        PropertyRepository(remoteDataSource: getIt<PropertyRemoteDataSource>()),
  );

  getIt.registerFactory<property.PropertyDetailsCubit>(
    () => property.PropertyDetailsCubit(
      propertyRepository: getIt<PropertyRepository>(),
    ),
  );

  // Add Property
  getIt.registerLazySingleton<AddPropertyRemoteDataSource>(
    () => AddPropertyRemoteDataSource(getIt<DioClient>()),
  );

  getIt.registerLazySingleton<AddPropertyRepository>(
    () => AddPropertyRepositoryImpl(getIt<AddPropertyRemoteDataSource>()),
  );
  getIt.registerLazySingleton<EditPropertyRemoteDataSource>(
    () => EditPropertyRemoteDataSource(getIt<DioClient>()),
  );
  getIt.registerLazySingleton<EditPropertyRepository>(
    () => EditPropertyRepositoryImpl(
      remoteDataSource: getIt<EditPropertyRemoteDataSource>(),
      addPropertyRepository: getIt<AddPropertyRepository>(),
    ),
  );
  // Each add-property flow owns its form cubits.
  getIt.registerFactory<BasicInfoCubit>(
    () => BasicInfoCubit(repository: getIt<AddPropertyRepository>()),
  );
  getIt.registerFactory<add_property.PropertyDetailsCubit>(
    add_property.PropertyDetailsCubit.new,
  );
  getIt.registerFactory<PropertyLocationCubit>(PropertyLocationCubit.new);
  getIt.registerFactory<PropertyMediaCubit>(
    () => PropertyMediaCubit(repository: getIt<AddPropertyRepository>()),
  );
  getIt.registerFactory<add_property.PropertyDetailsCubit>(
    add_property.PropertyDetailsCubit.new,
  );
  getIt.registerFactory<PropertyPricingCubit>(PropertyPricingCubit.new);
  getIt.registerFactory<AddPropertyCubit>(
    () => AddPropertyCubit(repository: getIt<AddPropertyRepository>()),
  );

  getIt.registerLazySingleton<OwnerPropertiesRepository>(
    () =>
        OwnerPropertiesRepository(getIt<DioClient>(), getIt<AuthRepository>()),
  );
  getIt.registerFactory<OwnerPropertiesCubit>(
    () => OwnerPropertiesCubit(getIt<OwnerPropertiesRepository>()),
  );
}
