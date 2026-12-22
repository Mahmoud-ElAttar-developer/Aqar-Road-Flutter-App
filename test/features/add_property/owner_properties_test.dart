import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:real_estate_app/core/constants/api_constants.dart';
import 'package:real_estate_app/core/di/injection_container.dart';
import 'package:real_estate_app/core/network/app_interceptors.dart';
import 'package:real_estate_app/core/network/dio_client.dart';
import 'package:real_estate_app/core/services/token_storage.dart';
import 'package:real_estate_app/core/widgets/app_messenger.dart';
import 'package:real_estate_app/features/add_property/data/repositories/owner_properties_repository.dart';
import 'package:real_estate_app/features/add_property/presentation/view_models/owner_properties/owner_properties_cubit.dart';
import 'package:real_estate_app/features/add_property/presentation/views/owner_properties_view.dart';
import 'package:real_estate_app/features/add_property/presentation/widgets/add_property_loading.dart';
import 'package:real_estate_app/features/add_property/presentation/widgets/owner_property_card.dart';
import 'package:real_estate_app/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:real_estate_app/features/auth/data/repositories/auth_repository.dart';
import 'package:real_estate_app/features/edit_property/data/models/edit_property_details_model.dart';
import 'package:real_estate_app/features/edit_property/data/models/edit_property_update_request_model.dart';
import 'package:real_estate_app/features/edit_property/data/repositories/edit_property_repository.dart';
import 'package:real_estate_app/features/property/data/models/property_purpose.dart';
import 'package:real_estate_app/features/search/data/models/filter_option_model.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:real_estate_app/core/services/auth_session_manager.dart';

class _FakeHttpClientAdapter implements HttpClientAdapter {
  _FakeHttpClientAdapter(this.handler);

  final Future<ResponseBody> Function(RequestOptions options) handler;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) => handler(options);

  @override
  void close({bool force = false}) {}
}

class _FakeEditPropertyRepository implements EditPropertyRepository {
  int updateCalls = 0;

  @override
  Future<EditPropertyDetailsModel> getPropertyDetails(String propertyId) async {
    expect(propertyId, 'p1');
    return const EditPropertyDetailsModel(
      title: 'منزل للتعديل',
      description: 'وصف العقار',
      propertyTypeId: 'type-1',
      propertyTypeName: 'فيلا',
      purpose: PropertyPurpose.sale,
      price: 2500000,
      currency: 'EGP',
      areaSize: 120,
      areaUnit: 'SquareMeter',
      bedroomsCount: 3,
      bathroomsCount: 2,
      address: 'شارع النيل',
      city: 'الجيزة',
      state: 'الجيزة',
      country: 'مصر',
      postalCode: '12345',
    );
  }

  @override
  Future<List<FilterOptionModel>> getActivePropertyTypes() async => const [
    FilterOptionModel(id: 'type-1', name: 'فيلا'),
  ];

  @override
  Future<void> updateProperty({
    required String propertyId,
    required EditPropertyUpdateRequestModel request,
  }) async {
    updateCalls++;
    expect(propertyId, 'p1');
    expect(request.propertyTypeId, 'type-1');
  }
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

Map<String, dynamic> _sampleItem({required String id, required String title}) =>
    {
      'id': id,
      'title': title,
      'purpose': 'Sale',
      'status': 'Available',
      'publicationState': 'PendingReview',
      'propertyType': 'Apartment',
      'price': 2500000.0,
      'currency': 'EGP',
      'city': 'الشيخ زايد',
      'state': 'الجيزة',
      'primaryImage': '',
      'createdAtUtc': '2026-12-20T06:36:40.1883162+00:00',
      'publishedAtUtc': null,
    };

Future<
  ({
    DioClient dioClient,
    AuthRepository authRepository,
    OwnerPropertiesRepository repository,
  })
>
_createDependencies({
  required Future<ResponseBody> Function(RequestOptions options) handler,
  bool loggedIn = true,
}) async {
  SharedPreferences.setMockInitialValues(
    loggedIn ? {'auth_token': 'test-token'} : {},
  );
  final prefs = await SharedPreferences.getInstance();
  final tokenStorage = TokenStorage(prefs);
  final interceptors = AppInterceptors(
    tokenStorage,
    AuthSessionManager(),
    baseUrl: ApiConstants.baseUrl,
  );
  final dioClient = DioClient(interceptors, baseUrl: ApiConstants.baseUrl);
  dioClient.dio.httpClientAdapter = _FakeHttpClientAdapter(handler);
  final authRepository = AuthRepository(
    remoteDataSource: AuthRemoteDataSource(dioClient),
    tokenStorage: tokenStorage,
  );
  final repository = OwnerPropertiesRepository(dioClient, authRepository);
  return (
    dioClient: dioClient,
    authRepository: authRepository,
    repository: repository,
  );
}

void _registerDependencies(OwnerPropertiesRepository repository) {
  getIt.registerLazySingleton<OwnerPropertiesRepository>(() => repository);
  getIt.registerFactory<OwnerPropertiesCubit>(
    () => OwnerPropertiesCubit(getIt<OwnerPropertiesRepository>()),
  );
}

Widget _wrapWithApp(Widget child) {
  return ScreenUtilInit(
    designSize: const Size(390, 844),
    minTextAdapt: true,
    builder: (_, _) => MaterialApp(
      scaffoldMessengerKey: AppMessenger.key,
      home: Scaffold(body: child),
    ),
  );
}

void main() {
  tearDown(() async {
    await getIt.reset();
  });

  group('OwnerPropertiesCubit states and retry', () {
    test('emits loading then success across multiple pages', () async {
      final deps = await _createDependencies(
        handler: (options) async {
          final page = options.queryParameters['page'] as int;
          if (page == 1) {
            return _jsonResponse({
              'items': [_sampleItem(id: 'p1', title: 'شقة أولى')],
              'page': 1,
              'pageSize': 20,
              'totalCount': 2,
              'totalPages': 2,
            }, 200);
          }
          return _jsonResponse({
            'items': [_sampleItem(id: 'p2', title: 'شقة ثانية')],
            'page': 2,
            'pageSize': 20,
            'totalCount': 2,
            'totalPages': 2,
          }, 200);
        },
      );

      final cubit = OwnerPropertiesCubit(deps.repository);
      final expectation = expectLater(
        cubit.stream,
        emitsInOrder([
          isA<OwnerPropertiesState>().having(
            (s) => s.status,
            'status',
            OwnerPropertiesStatus.loading,
          ),
          isA<OwnerPropertiesState>().having(
            (s) => s.status,
            'status',
            OwnerPropertiesStatus.success,
          ),
        ]),
      );

      await cubit.loadProperties();
      await expectation;
      expect(cubit.state.items.map((e) => e.id).toList(), ['p1', 'p2']);
      expect(cubit.state.errorMessage, isNull);
      await cubit.close();
    });

    test('emits loading then empty when API returns no items', () async {
      final deps = await _createDependencies(
        handler: (_) async => _jsonResponse({
          'items': <dynamic>[],
          'page': 1,
          'pageSize': 20,
          'totalCount': 0,
          'totalPages': 1,
        }, 200),
      );

      final cubit = OwnerPropertiesCubit(deps.repository);
      final expectation = expectLater(
        cubit.stream,
        emitsInOrder([
          isA<OwnerPropertiesState>().having(
            (s) => s.status,
            'status',
            OwnerPropertiesStatus.loading,
          ),
          isA<OwnerPropertiesState>().having(
            (s) => s.status,
            'status',
            OwnerPropertiesStatus.empty,
          ),
        ]),
      );

      await cubit.loadProperties();
      await expectation;
      expect(cubit.state.items, isEmpty);
      await cubit.close();
    });

    test('maps 401, 403, connection error, and unexpected error', () async {
      final unauthDeps = await _createDependencies(
        loggedIn: false,
        handler: (_) async => _jsonResponse({}, 200),
      );
      final unauthCubit = OwnerPropertiesCubit(unauthDeps.repository);
      await unauthCubit.loadProperties();
      expect(unauthCubit.state.status, OwnerPropertiesStatus.failure);
      expect(unauthCubit.state.errorMessage, 'سجّل الدخول لعرض عقاراتك');
      await unauthCubit.close();

      final forbiddenDeps = await _createDependencies(
        handler: (_) async => _jsonResponse({'message': 'Forbidden'}, 403),
      );
      final forbiddenCubit = OwnerPropertiesCubit(forbiddenDeps.repository);
      await forbiddenCubit.loadProperties();
      expect(forbiddenCubit.state.status, OwnerPropertiesStatus.failure);
      expect(forbiddenCubit.state.errorMessage, 'ليس لديك صلاحية');
      await forbiddenCubit.close();

      final connDeps = await _createDependencies(
        handler: (options) => Future.error(
          DioException(
            requestOptions: options,
            type: DioExceptionType.connectionError,
          ),
        ),
      );
      final connCubit = OwnerPropertiesCubit(connDeps.repository);
      await connCubit.loadProperties();
      expect(connCubit.state.status, OwnerPropertiesStatus.failure);
      expect(connCubit.state.errorMessage, 'لا يوجد اتصال بالإنترنت');
      await connCubit.close();

      final serverDeps = await _createDependencies(
        handler: (_) async => _jsonResponse({'message': 'Server error'}, 500),
      );
      final serverCubit = OwnerPropertiesCubit(serverDeps.repository);
      await serverCubit.loadProperties();
      expect(serverCubit.state.status, OwnerPropertiesStatus.failure);
      expect(serverCubit.state.errorMessage, 'حدث خطأ غير متوقع');
      await serverCubit.close();
    });

    test('recovers from failure to success on retry', () async {
      var attempt = 0;
      final deps = await _createDependencies(
        handler: (_) async {
          attempt++;
          if (attempt == 1) {
            return _jsonResponse({'message': 'Server error'}, 500);
          }
          return _jsonResponse({
            'items': [_sampleItem(id: 'p1', title: 'شقة بعد المحاولة')],
            'page': 1,
            'pageSize': 20,
            'totalCount': 1,
            'totalPages': 1,
          }, 200);
        },
      );

      final cubit = OwnerPropertiesCubit(deps.repository);
      await cubit.loadProperties();
      expect(cubit.state.status, OwnerPropertiesStatus.failure);

      await cubit.loadProperties();
      expect(cubit.state.status, OwnerPropertiesStatus.success);
      expect(cubit.state.items.single.title, 'شقة بعد المحاولة');
      await cubit.close();
    });
  });

  group('OwnerPropertiesView widget states and retry', () {
    testWidgets('renders loading, failure, retry -> success', (tester) async {
      var attempt = 0;
      final firstCompleter = Completer<ResponseBody>();
      final deps = await _createDependencies(
        handler: (_) {
          attempt++;
          if (attempt == 1) {
            return firstCompleter.future;
          }
          return Future.value(
            _jsonResponse({
              'items': [_sampleItem(id: 'p1', title: 'شقة في الشيخ زايد')],
              'page': 1,
              'pageSize': 20,
              'totalCount': 1,
              'totalPages': 1,
            }, 200),
          );
        },
      );
      _registerDependencies(deps.repository);

      await tester.pumpWidget(_wrapWithApp(const OwnerPropertiesView()));
      await tester.pump();
      expect(find.byType(AddPropertyLoading), findsOneWidget);

      firstCompleter.complete(_jsonResponse({'message': 'Forbidden'}, 403));
      await tester.pumpAndSettle();
      expect(find.text('ليس لديك صلاحية'), findsOneWidget);
      expect(find.text('إعادة المحاولة'), findsOneWidget);

      await tester.tap(find.text('إعادة المحاولة'));
      await tester.pumpAndSettle();
      expect(find.text('شقة في الشيخ زايد'), findsOneWidget);
      expect(find.text('تم حذف العقار بنجاح'), findsNothing);
    });

    testWidgets('renders empty state when API returns no items', (
      tester,
    ) async {
      final deps = await _createDependencies(
        handler: (_) async => _jsonResponse({
          'items': <dynamic>[],
          'page': 1,
          'pageSize': 20,
          'totalCount': 0,
          'totalPages': 1,
        }, 200),
      );
      _registerDependencies(deps.repository);

      await tester.pumpWidget(_wrapWithApp(const OwnerPropertiesView()));
      await tester.pumpAndSettle();

      expect(find.text('لا توجد عقارات'), findsOneWidget);
      expect(find.text('تم حذف العقار بنجاح'), findsNothing);
    });

    testWidgets(
      'Edit returns to the list and refreshes only after save success',
      (tester) async {
        tester.view.physicalSize = const Size(390, 1100);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        var ownerListCalls = 0;
        final deps = await _createDependencies(
          handler: (options) async {
            ownerListCalls++;
            return _jsonResponse({
              'items': [_sampleItem(id: 'p1', title: 'منزل للتعديل')],
              'page': 1,
              'pageSize': 20,
              'totalCount': 1,
              'totalPages': 1,
            }, 200);
          },
        );
        final editRepository = _FakeEditPropertyRepository();
        _registerDependencies(deps.repository);
        getIt.registerLazySingleton<EditPropertyRepository>(
          () => editRepository,
        );

        await tester.pumpWidget(_wrapWithApp(const OwnerPropertiesView()));
        await tester.pumpAndSettle();
        expect(ownerListCalls, 1);

        await tester.tap(find.text('تعديل'));
        await tester.pumpAndSettle();
        expect(find.text('منزل للتعديل'), findsWidgets);

        await tester.ensureVisible(find.text('حفظ التغييرات'));
        await tester.tap(find.text('حفظ التغييرات'));
        await tester.pumpAndSettle();

        expect(editRepository.updateCalls, 1);
        expect(ownerListCalls, 2);
        expect(find.byType(OwnerPropertyCard), findsOneWidget);
      },
    );
  });

  group('OwnerProperties delete flow', () {
    test(
      'prevents duplicate deletion requests while a delete is in flight',
      () async {
        var deleteCalls = 0;
        var getCalls = 0;
        final deleteStarted = Completer<void>();
        final deleteCompleter = Completer<ResponseBody>();

        final deps = await _createDependencies(
          handler: (options) async {
            if (options.method == 'DELETE') {
              deleteCalls++;
              if (!deleteStarted.isCompleted) {
                deleteStarted.complete();
              }
              expect(options.path, endsWith('/api/Properties/p1'));
              return deleteCompleter.future;
            }
            getCalls++;
            return _jsonResponse({
              'items': [
                _sampleItem(id: 'p1', title: 'عقار أول'),
                _sampleItem(id: 'p2', title: 'عقار ثانٍ'),
              ],
              'page': 1,
              'pageSize': 20,
              'totalCount': 2,
              'totalPages': 1,
            }, 200);
          },
        );

        final cubit = OwnerPropertiesCubit(deps.repository);
        await cubit.loadProperties();
        expect(getCalls, 1);

        final first = cubit.deleteProperty('p1');
        await deleteStarted.future;
        final second = cubit.deleteProperty('p1');
        final third = cubit.deleteProperty('p2');
        await second;
        await third;

        expect(deleteCalls, 1);
        expect(cubit.state.deletingPropertyId, 'p1');

        deleteCompleter.complete(_jsonResponse({}, 204));
        await first;

        expect(cubit.state.deletingPropertyId, isNull);
        expect(cubit.state.status, OwnerPropertiesStatus.success);
        expect(cubit.state.items.map((e) => e.id).toList(), ['p2']);
        expect(getCalls, 1);
        await cubit.close();
      },
    );

    testWidgets(
      'cancel closes confirmation dialog without making a DELETE request',
      (tester) async {
        tester.view.physicalSize = const Size(390, 844);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        var deleteCalls = 0;
        final deps = await _createDependencies(
          handler: (options) async {
            if (options.method == 'DELETE') {
              deleteCalls++;
              return _jsonResponse({}, 204);
            }
            return _jsonResponse({
              'items': [_sampleItem(id: 'p1', title: 'شقة للإلغاء')],
              'page': 1,
              'pageSize': 20,
              'totalCount': 1,
              'totalPages': 1,
            }, 200);
          },
        );
        _registerDependencies(deps.repository);

        await tester.pumpWidget(_wrapWithApp(const OwnerPropertiesView()));
        await tester.pumpAndSettle();

        await tester.tap(find.text('حذف'));
        await tester.pumpAndSettle();

        expect(find.text('حذف العقار'), findsOneWidget);
        expect(find.text('هل أنت متأكد من حذف هذا العقار؟'), findsOneWidget);
        expect(find.text('إلغاء'), findsOneWidget);

        await tester.tap(find.text('إلغاء'));
        await tester.pumpAndSettle();

        expect(find.text('حذف العقار'), findsNothing);
        expect(deleteCalls, 0);
        expect(find.text('شقة للإلغاء'), findsOneWidget);
        expect(find.text('تم حذف العقار بنجاح'), findsNothing);
      },
    );

    testWidgets(
      'confirm shows per-card loading, keeps other cards unaffected, removes item without refetch',
      (tester) async {
        tester.view.physicalSize = const Size(390, 1100);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        var getCalls = 0;
        var deleteCalls = 0;
        final deleteCompleter = Completer<ResponseBody>();

        final deps = await _createDependencies(
          handler: (options) async {
            if (options.method == 'DELETE') {
              deleteCalls++;
              expect(options.path, '/api/Properties/p1');
              return deleteCompleter.future;
            }
            getCalls++;
            return _jsonResponse({
              'items': [
                _sampleItem(id: 'p1', title: 'العقار المحذوف'),
                _sampleItem(id: 'p2', title: 'العقار الباقي'),
              ],
              'page': 1,
              'pageSize': 20,
              'totalCount': 2,
              'totalPages': 1,
            }, 200);
          },
        );
        _registerDependencies(deps.repository);

        await tester.pumpWidget(_wrapWithApp(const OwnerPropertiesView()));
        await tester.pumpAndSettle();
        expect(getCalls, 1);

        // Tap Delete on the first card.
        await tester.tap(find.text('حذف').first);
        await tester.pumpAndSettle();

        // Confirm inside dialog and let dialog exit animation complete while DELETE is still pending.
        await tester.tap(find.text('حذف').last);
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 300));

        expect(deleteCalls, 1);
        // Only the selected card's Delete button shows AddPropertyLoading; the second card keeps 'حذف'.
        expect(
          find.descendant(
            of: find.byType(OwnerPropertyCard).first,
            matching: find.byType(AddPropertyLoading),
          ),
          findsOneWidget,
        );
        expect(
          find.descendant(
            of: find.byType(OwnerPropertyCard).last,
            matching: find.byType(AddPropertyLoading),
          ),
          findsNothing,
        );
        expect(find.text('حذف'), findsOneWidget);
        expect(find.text('العقار المحذوف'), findsOneWidget);
        expect(find.text('العقار الباقي'), findsOneWidget);
        expect(find.text('تم حذف العقار بنجاح'), findsNothing);

        deleteCompleter.complete(_jsonResponse({}, 204));
        await tester.pumpAndSettle();

        expect(find.byType(AddPropertyLoading), findsNothing);
        expect(find.text('العقار المحذوف'), findsNothing);
        expect(find.text('العقار الباقي'), findsOneWidget);
        expect(find.text('تم حذف العقار بنجاح'), findsOneWidget);
        expect(find.byType(SnackBar), findsOneWidget);
        // Entire list was NOT fetched again.
        expect(getCalls, 1);

        // Let the SnackBar auto-dismiss and confirm it is not shown again on rebuild.
        await tester.pump(const Duration(seconds: 5));
        await tester.pumpAndSettle();
        expect(find.text('تم حذف العقار بنجاح'), findsNothing);
      },
    );

    testWidgets(
      'failed deletion keeps property in list, stops loading, and shows error',
      (tester) async {
        tester.view.physicalSize = const Size(390, 844);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final deps = await _createDependencies(
          handler: (options) async {
            if (options.method == 'DELETE') {
              return _jsonResponse({'message': 'Forbidden'}, 403);
            }
            return _jsonResponse({
              'items': [_sampleItem(id: 'p1', title: 'عقار محمي')],
              'page': 1,
              'pageSize': 20,
              'totalCount': 1,
              'totalPages': 1,
            }, 200);
          },
        );
        _registerDependencies(deps.repository);

        await tester.pumpWidget(_wrapWithApp(const OwnerPropertiesView()));
        await tester.pumpAndSettle();

        await tester.tap(find.text('حذف'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('حذف').last);
        await tester.pumpAndSettle();

        expect(find.byType(AddPropertyLoading), findsNothing);
        expect(find.text('عقار محمي'), findsOneWidget);
        expect(find.text('ليس لديك صلاحية'), findsOneWidget);
        expect(find.text('تم حذف العقار بنجاح'), findsNothing);
      },
    );

    testWidgets(
      'deleting the last property transitions to empty state without refetch',
      (tester) async {
        tester.view.physicalSize = const Size(390, 844);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        var getCalls = 0;
        final deps = await _createDependencies(
          handler: (options) async {
            if (options.method == 'DELETE') {
              return _jsonResponse({}, 200);
            }
            getCalls++;
            return _jsonResponse({
              'items': [_sampleItem(id: 'p1', title: 'آخر عقار')],
              'page': 1,
              'pageSize': 20,
              'totalCount': 1,
              'totalPages': 1,
            }, 200);
          },
        );
        _registerDependencies(deps.repository);

        await tester.pumpWidget(_wrapWithApp(const OwnerPropertiesView()));
        await tester.pumpAndSettle();
        expect(getCalls, 1);

        await tester.tap(find.text('حذف'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('حذف').last);
        await tester.pumpAndSettle();

        expect(find.text('آخر عقار'), findsNothing);
        expect(find.text('لا توجد عقارات'), findsOneWidget);
        expect(find.text('تم حذف العقار بنجاح'), findsOneWidget);
        expect(getCalls, 1);
      },
    );
  });
}
