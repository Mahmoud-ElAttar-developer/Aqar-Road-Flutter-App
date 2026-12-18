import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:real_estate_app/core/constants/api_constants.dart';
import 'package:real_estate_app/core/network/app_interceptors.dart';
import 'package:real_estate_app/core/network/dio_client.dart';
import 'package:real_estate_app/core/services/token_storage.dart';
import 'package:real_estate_app/features/home/data/datasources/home_remote_data_source.dart';
import 'package:real_estate_app/features/home/data/models/properties_response_model.dart';
import 'package:real_estate_app/features/home/data/models/property_category_model.dart';
import 'package:real_estate_app/features/home/data/repositories/home_repository.dart';
import 'package:real_estate_app/features/home/presentation/view_models/home_cubit.dart';
import 'package:real_estate_app/features/home/presentation/view_models/home_state.dart';
import 'package:real_estate_app/features/home/presentation/widgets/categories_section.dart';
import 'package:real_estate_app/features/home/presentation/widgets/featured_section.dart';
import 'package:real_estate_app/l10n/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _FakeHttpClientAdapter implements HttpClientAdapter {
  _FakeHttpClientAdapter(this.handler);

  final Future<ResponseBody> Function(RequestOptions options) handler;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) {
    return handler(options);
  }

  @override
  void close({bool force = false}) {}
}

ResponseBody _jsonResponse(Map<String, dynamic> body, int statusCode) {
  return ResponseBody.fromString(
    jsonEncode(body),
    statusCode,
    headers: {
      Headers.contentTypeHeader: [Headers.jsonContentType],
    },
  );
}

Map<String, dynamic> _sampleApiPayload() => {
  'items': [
    {
      'id': 'ca21e7ae-d7b2-4940-812f-3c58437488e2',
      'title': 'شقة للبيع في مدينة نصر',
      'purpose': 'Sale',
      'status': 'Available',
      'propertyType': 'Apartment',
      'price': 2500000.00,
      'currency': 'EGP',
      'areaSize': 140.00,
      'areaUnit': 'SquareMeter',
      'rentPeriod': null,
      'bedroomsCount': 3,
      'bathroomsCount': 2,
      'primaryImage': null,
      'city': 'Cairo',
      'state': 'Cairo',
      'publishedAtUtc': '2026-11-10T09:51:51.68+00:00',
      'isFavorited': null,
    },
    {
      'id': '60b62f07-ad6a-4e3a-8754-977f78ca047c',
      'title': 'فيلا للإيجار في التجمع الخامس',
      'purpose': 'Rent',
      'status': 'Available',
      'propertyType': 'Villa',
      'price': 45000.00,
      'currency': 'EGP',
      'areaSize': 350.00,
      'areaUnit': 'SquareMeter',
      'rentPeriod': 'Monthly',
      'bedroomsCount': 5,
      'bathroomsCount': 4,
      'primaryImage': null,
      'city': 'New Cairo',
      'state': 'Cairo',
      'publishedAtUtc': '2026-11-10T09:51:51.68+00:00',
      'isFavorited': null,
    },
    {
      'id': 'd72e6b3c-43db-4070-96c3-46077d88a892',
      'title': 'محل تجاري للبيع في مدينة نصر',
      'purpose': 'Sale',
      'status': 'Available',
      'propertyType': 'Shop',
      'price': 4200000.00,
      'currency': 'EGP',
      'areaSize': 85.00,
      'areaUnit': 'SquareMeter',
      'rentPeriod': null,
      'bedroomsCount': 0,
      'bathroomsCount': 1,
      'primaryImage': null,
      'city': 'Nasr City',
      'state': 'Cairo',
      'publishedAtUtc': '2026-11-10T09:51:51.68+00:00',
      'isFavorited': null,
    },
  ],
  'page': 1,
  'pageSize': 20,
  'totalCount': 3,
  'totalPages': 1,
};

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late TokenStorage tokenStorage;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    tokenStorage = TokenStorage(prefs);
  });

  DioClient buildClient(
    Future<ResponseBody> Function(RequestOptions options) handler,
  ) {
    final dioClient = DioClient(
      AppInterceptors(tokenStorage, baseUrl: ApiConstants.baseUrl),
      baseUrl: ApiConstants.baseUrl,
    );
    dioClient.dio.httpClientAdapter = _FakeHttpClientAdapter(handler);
    return dioClient;
  }

  group('Home models & repository', () {
    test('PropertiesResponseModel parses /api/Properties payload', () {
      final response = PropertiesResponseModel.fromJson(_sampleApiPayload());

      expect(response.totalCount, 3);
      expect(response.items, hasLength(3));

      final first = response.items.first;
      expect(first.propertyType, 'Apartment');
      expect(first.locationLabel, 'Cairo');
      expect(first.imageUrl, isEmpty);
      expect(first.isFavorited, isFalse);

      final second = response.items[1];
      expect(second.propertyType, 'Villa');
      expect(second.locationLabel, 'New Cairo, Cairo');
      expect(second.rentPeriod, 'Monthly');
    });

    test('HomeRepository fetches properties from /api/Properties', () async {
      late RequestOptions capturedOptions;
      final dioClient = buildClient((options) async {
        capturedOptions = options;
        return _jsonResponse(_sampleApiPayload(), 200);
      });

      final repo = HomeRepository(
        remoteDataSource: HomeRemoteDataSource(dioClient),
      );

      final result = await repo.getProperties();

      expect(capturedOptions.path, ApiConstants.propertiesEndpoint);
      expect(capturedOptions.method, 'GET');
      expect(result.items, hasLength(3));
    });
  });

  group('HomeCubit', () {
    test('loadProperties builds categories and filters by category', () async {
      final dioClient = buildClient(
        (_) async => _jsonResponse(_sampleApiPayload(), 200),
      );
      final cubit = HomeCubit(
        homeRepository: HomeRepository(
          remoteDataSource: HomeRemoteDataSource(dioClient),
        ),
      );

      await cubit.loadProperties();

      expect(cubit.state.status, HomeStatus.success);
      expect(cubit.state.allProperties, hasLength(3));
      expect(cubit.state.filteredProperties, hasLength(3));
      expect(cubit.state.selectedCategoryId, PropertyCategoryModel.allId);
      expect(
        cubit.state.categories.map((c) => c.id),
        containsAll(['all', 'apartment', 'villa', 'shop']),
      );

      cubit.selectCategory('villa');
      expect(cubit.state.selectedCategoryId, 'villa');
      expect(cubit.state.filteredProperties, hasLength(1));
      expect(cubit.state.filteredProperties.single.propertyType, 'Villa');

      cubit.selectCategory(PropertyCategoryModel.allId);
      expect(cubit.state.filteredProperties, hasLength(3));

      await cubit.close();
    });

    test('loadProperties emits failure when API fails', () async {
      final dioClient = buildClient((options) async {
        throw DioException(
          requestOptions: options,
          type: DioExceptionType.connectionError,
        );
      });
      final cubit = HomeCubit(
        homeRepository: HomeRepository(
          remoteDataSource: HomeRemoteDataSource(dioClient),
        ),
      );

      await cubit.loadProperties();

      expect(cubit.state.status, HomeStatus.failure);
      expect(cubit.state.errorMessage, isNotEmpty);

      await cubit.close();
    });
  });

  group('Home categories widgets', () {
    testWidgets('displays categories and filters property cards on tap', (
      tester,
    ) async {
      final dioClient = buildClient(
        (_) async => _jsonResponse(_sampleApiPayload(), 200),
      );
      final homeCubit = HomeCubit(
        homeRepository: HomeRepository(
          remoteDataSource: HomeRemoteDataSource(dioClient),
        ),
      );
      await homeCubit.loadProperties();

      await tester.pumpWidget(
        ScreenUtilInit(
          designSize: const Size(390, 844),
          builder: (_, _) => MaterialApp(
            locale: const Locale('ar'),
            supportedLocales: const [Locale('ar'), Locale('en')],
            localizationsDelegates: const [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            home: BlocProvider.value(
              value: homeCubit,
              child: const Scaffold(
                body: SingleChildScrollView(
                  child: Column(
                    children: [
                      CategoriesSection(),
                      FeaturedSection(),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('كل العقارات'), findsOneWidget);
      expect(find.text('شقق'), findsOneWidget);
      expect(find.text('فلل'), findsOneWidget);
      expect(find.text('شقة للبيع في مدينة نصر'), findsOneWidget);

      await tester.tap(find.text('فلل'));
      await tester.pumpAndSettle();

      expect(find.text('فيلا للإيجار في التجمع الخامس'), findsOneWidget);
      expect(find.text('شقة للبيع في مدينة نصر'), findsNothing);

      await homeCubit.close();
    });
  });
}
