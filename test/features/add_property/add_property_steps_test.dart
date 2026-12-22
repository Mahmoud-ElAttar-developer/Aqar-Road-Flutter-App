import 'dart:async';
import 'dart:collection';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:latlong2/latlong.dart';
import 'package:real_estate_app/core/di/injection_container.dart';
import 'package:real_estate_app/core/theme/app_colors.dart';
import 'package:real_estate_app/core/widgets/custom_primary_button.dart';
import 'package:real_estate_app/features/add_property/data/models/add_property_request_model.dart';
import 'package:real_estate_app/features/add_property/data/models/add_property_response_model.dart';
import 'package:real_estate_app/features/add_property/data/models/property_media_model.dart';
import 'package:real_estate_app/features/add_property/data/models/uploaded_image_model.dart';
import 'package:real_estate_app/features/add_property/data/repositories/add_property_repository.dart';
import 'package:real_estate_app/features/add_property/presentation/view_models/add_property/add_property_cubit.dart';
import 'package:real_estate_app/features/add_property/presentation/view_models/add_property_mock_data.dart';
import 'package:real_estate_app/features/add_property/presentation/view_models/basic_info/basic_info_cubit.dart';
import 'package:real_estate_app/features/add_property/presentation/view_models/property_details/property_details_cubit.dart';
import 'package:real_estate_app/features/add_property/presentation/view_models/property_location/property_location_cubit.dart';
import 'package:real_estate_app/features/add_property/presentation/view_models/property_location/property_location_state.dart';
import 'package:real_estate_app/features/add_property/presentation/view_models/property_media/property_media_cubit.dart';
import 'package:real_estate_app/features/add_property/presentation/view_models/property_pricing/property_pricing_cubit.dart';
import 'package:real_estate_app/features/add_property/presentation/views/add_property_basic_info_view.dart';
import 'package:real_estate_app/features/add_property/presentation/views/add_property_details_view.dart';
import 'package:real_estate_app/features/add_property/presentation/views/add_property_media_view.dart';
import 'package:real_estate_app/features/add_property/presentation/views/add_property_pricing_view.dart';
import 'package:real_estate_app/features/add_property/presentation/views/select_property_location_view.dart';
import 'package:real_estate_app/features/add_property/presentation/widgets/add_property_loading.dart';
import 'package:real_estate_app/features/add_property/presentation/widgets/add_property_nav_buttons.dart';
import 'package:real_estate_app/features/add_property/presentation/widgets/media_upload/image_preview_tile.dart';
import 'package:real_estate_app/features/property/data/models/property_purpose.dart';
import 'package:real_estate_app/features/search/data/models/filter_option_model.dart';

class _FakeAddPropertyRepository implements AddPropertyRepository {
  Completer<List<FilterOptionModel>>? typesCompleter;
  Completer<AddPropertyResponseModel>? createCompleter;
  int createCalls = 0;
  int uploadCalls = 0;
  int statusPatchCalls = 0;

  @override
  Future<List<FilterOptionModel>> getActivePropertyTypes() {
    if (typesCompleter != null) return typesCompleter!.future;
    return Future.value(const [
      FilterOptionModel(
        id: 'a1000000-0000-0000-0000-000000000001',
        name: 'شقة',
      ),
    ]);
  }

  @override
  Future<AddPropertyResponseModel> createProperty(
    AddPropertyRequestModel request,
  ) {
    createCalls++;
    if (createCompleter != null) return createCompleter!.future;
    return Future.value(
      const AddPropertyResponseModel(
        id: 'prop-1',
        title: 'شقة في الشيخ زايد',
        purpose: 'Sale',
        status: 'Available',
        publicationState: 'Draft',
        ownerId: 'owner-1',
        propertyTypeId: 'a1000000-0000-0000-0000-000000000001',
        price: 2500000,
        currency: 'EGP',
        city: 'الشيخ زايد',
        state: 'الجيزة',
        country: 'Egypt',
      ),
    );
  }

  @override
  Future<PropertyMediaModel> uploadPropertyMedia({
    required String propertyId,
    required String filePath,
    String? fileName,
  }) async {
    uploadCalls++;
    return PropertyMediaModel(
      id: 'media-$uploadCalls',
      type: 'Image',
      url: 'https://example.com/$uploadCalls.jpg',
      sortOrder: uploadCalls - 1,
      isPrimary: uploadCalls == 1,
    );
  }

  @override
  Future<List<PropertyMediaModel>> getPropertyMedia(String propertyId) async =>
      const [];

  @override
  Future<String> getPropertyPublicationState(String propertyId) async =>
      'Draft';

  @override
  Future<void> updatePropertyStatus({
    required String propertyId,
    required String targetStatus,
    String? reason,
  }) async {
    statusPatchCalls++;
  }
}

class _FakeLocationCubit extends PropertyLocationCubit {
  Completer<LatLng?>? completer;

  @override
  Future<LatLng?> getCurrentLocation() {
    emit(const PropertyLocationState(isGettingLocation: true));
    return (completer ??= Completer<LatLng?>()).future;
  }

  void finish() {
    if (!isClosed) {
      emit(const PropertyLocationState(isGettingLocation: false));
    }
  }
}

class _SeedableMediaCubit extends PropertyMediaCubit {
  _SeedableMediaCubit({required super.repository});

  void seedImages(List<UploadedImageModel> images) {
    emit(state.copyWith(images: UnmodifiableListView(images)));
  }
}

Widget _wrapApp(Widget child) {
  return ScreenUtilInit(
    designSize: const Size(390, 844),
    minTextAdapt: true,
    builder: (_, _) => MaterialApp(
      builder: (context, appChild) => MediaQuery(
        data: MediaQuery.of(
          context,
        ).copyWith(textScaler: const TextScaler.linear(0.55)),
        child: appChild!,
      ),
      home: child,
    ),
  );
}

void _setPhoneViewport(WidgetTester tester) {
  tester.view.physicalSize = const Size(390, 844);
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
}

void main() {
  tearDown(() async {
    await getIt.reset();
  });

  group('AddPropertyNavButtons parity verification', () {
    testWidgets(
      'preserves dimensions, gold styling, disabled taps, and restored state',
      (tester) async {
        _setPhoneViewport(tester);
        var nextTaps = 0;
        var previousTaps = 0;

        await tester.pumpWidget(
          _wrapApp(
            Scaffold(
              body: AddPropertyNavButtons(
                nextText: 'نشر الإعلان',
                isNextLoading: false,
                isNextEnabled: true,
                onNext: () => nextTaps++,
                onPrevious: () => previousTaps++,
              ),
            ),
          ),
        );
        await tester.pump();

        final idleSize = tester.getSize(find.byType(CustomPrimaryButton).first);
        expect(idleSize.height, 48.0);

        await tester.tap(find.text('نشر الإعلان'));
        expect(nextTaps, 1);

        // Loading state (matching AddPropertyPricingView: isNextLoading: true, isNextEnabled: false).
        await tester.pumpWidget(
          _wrapApp(
            Scaffold(
              body: AddPropertyNavButtons(
                nextText: 'نشر الإعلان',
                isNextLoading: true,
                isNextEnabled: false,
                onNext: () => nextTaps++,
                onPrevious: () => previousTaps++,
              ),
            ),
          ),
        );
        await tester.pump();

        final loader = find.byType(AddPropertyLoading);
        expect(loader, findsOneWidget);
        expect(find.byType(CircularProgressIndicator), findsNothing);
        expect(find.text('نشر الإعلان'), findsNothing);

        final loadingBox = find.ancestor(
          of: loader,
          matching: find.byType(DecoratedBox),
        );
        final loadingSize = tester.getSize(loadingBox.first);
        expect(loadingSize.height, 48.0);
        expect(loadingSize.width, idleSize.width);

        final decorated = tester.widget<DecoratedBox>(loadingBox.first);
        final boxDecoration = decorated.decoration as BoxDecoration;
        expect(boxDecoration.color, AppColors.normalGold);
        expect(boxDecoration.borderRadius, BorderRadius.circular(8));

        // Tapping loading button must not invoke onNext.
        await tester.tap(loadingBox.first);
        expect(nextTaps, 1);

        // Previous button remains interactive independently.
        await tester.tap(find.text('السابق'));
        expect(previousTaps, 1);

        // Restoring isNextLoading: false while disabled keeps button disabled.
        await tester.pumpWidget(
          _wrapApp(
            Scaffold(
              body: AddPropertyNavButtons(
                nextText: 'نشر الإعلان',
                isNextLoading: false,
                isNextEnabled: false,
                onNext: () => nextTaps++,
                onPrevious: () => previousTaps++,
              ),
            ),
          ),
        );
        await tester.pump();

        expect(find.byType(AddPropertyLoading), findsNothing);
        await tester.tap(find.text('نشر الإعلان'));
        expect(nextTaps, 1);
      },
    );
  });

  group('All 4 Add Property steps', () {
    testWidgets(
      'Step 1 shows AddPropertyLoading, stops on success, and navigates to Step 2',
      (tester) async {
        _setPhoneViewport(tester);
        final repo = _FakeAddPropertyRepository()
          ..typesCompleter = Completer<List<FilterOptionModel>>();

        getIt.registerFactory<BasicInfoCubit>(
          () => BasicInfoCubit(repository: repo),
        );
        getIt.registerFactory<PropertyDetailsCubit>(PropertyDetailsCubit.new);
        getIt.registerFactory<PropertyMediaCubit>(
          () => PropertyMediaCubit(repository: repo),
        );
        getIt.registerFactory<PropertyPricingCubit>(PropertyPricingCubit.new);
        getIt.registerFactory<AddPropertyCubit>(
          () => AddPropertyCubit(repository: repo),
        );

        await tester.pumpWidget(_wrapApp(const AddPropertyBasicInfoView()));
        await tester.pump();

        expect(find.byType(AddPropertyLoading), findsOneWidget);
        expect(find.byType(CircularProgressIndicator), findsNothing);

        repo.typesCompleter!.complete(const [
          FilterOptionModel(
            id: 'a1000000-0000-0000-0000-000000000001',
            name: 'شقة',
          ),
        ]);
        await tester.pumpAndSettle();

        expect(find.byType(AddPropertyLoading), findsNothing);
        expect(find.text('شقة'), findsOneWidget);

        await tester.enterText(find.byType(TextFormField).first, 'شقة مميزة');
        await tester.tap(find.text('شقة'));
        await tester.tap(find.text('بيع'));
        await tester.pump();

        await tester.ensureVisible(find.text('التالي'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('التالي'));
        await tester.pumpAndSettle();

        expect(find.byType(AddPropertyDetailsView), findsOneWidget);
      },
    );

    testWidgets(
      'Step 2 location picker shows AddPropertyLoading while fetching GPS and stops',
      (tester) async {
        _setPhoneViewport(tester);
        final locationCubit = _FakeLocationCubit();
        getIt.registerFactory<PropertyLocationCubit>(() => locationCubit);

        final repo = _FakeAddPropertyRepository();
        await tester.pumpWidget(
          _wrapApp(
            MultiBlocProvider(
              providers: [
                BlocProvider(create: (_) => BasicInfoCubit(repository: repo)),
                BlocProvider(create: (_) => PropertyDetailsCubit()),
                BlocProvider(
                  create: (_) => PropertyMediaCubit(repository: repo),
                ),
                BlocProvider(create: (_) => PropertyPricingCubit()),
                BlocProvider(create: (_) => AddPropertyCubit(repository: repo)),
              ],
              child: const AddPropertyDetailsView(),
            ),
          ),
        );
        await tester.pump();

        expect(find.text('تحديد الموقع على الخريطة'), findsOneWidget);
        await tester.ensureVisible(find.text('تحديد الموقع على الخريطة'));
        await tester.tap(find.text('تحديد الموقع على الخريطة'));
        await tester.pumpAndSettle();

        expect(find.byType(SelectPropertyLocationView), findsOneWidget);
        await tester.tap(find.byIcon(Icons.my_location));
        await tester.pump();

        expect(find.byType(AddPropertyLoading), findsOneWidget);
        expect(find.byType(CircularProgressIndicator), findsNothing);

        locationCubit.completer!.complete(null);
        locationCubit.finish();
        await tester.pump();

        expect(find.byType(AddPropertyLoading), findsNothing);
      },
    );

    testWidgets(
      'Step 3 media upload shows AddPropertyLoading while uploading and stops on uploaded/failed',
      (tester) async {
        _setPhoneViewport(tester);
        final repo = _FakeAddPropertyRepository();
        final mediaCubit = _SeedableMediaCubit(repository: repo);
        addTearDown(mediaCubit.close);

        mediaCubit.seedImages(const [
          UploadedImageModel(
            id: '1',
            localPath: '/local/1.jpg',
            fileName: '1.jpg',
            uploadStatus: MediaUploadStatus.uploading,
          ),
        ]);

        await tester.pumpWidget(
          _wrapApp(
            MultiBlocProvider(
              providers: [
                BlocProvider(create: (_) => BasicInfoCubit(repository: repo)),
                BlocProvider(create: (_) => PropertyDetailsCubit()),
                BlocProvider<PropertyMediaCubit>.value(value: mediaCubit),
                BlocProvider(create: (_) => PropertyPricingCubit()),
                BlocProvider(create: (_) => AddPropertyCubit(repository: repo)),
              ],
              child: const AddPropertyMediaView(),
            ),
          ),
        );
        await tester.pump();

        expect(find.byType(ImagePreviewTile), findsOneWidget);
        expect(find.byType(AddPropertyLoading), findsOneWidget);
        expect(find.byType(CircularProgressIndicator), findsNothing);

        mediaCubit.seedImages(const [
          UploadedImageModel(
            id: '1',
            localPath: '/local/1.jpg',
            fileName: '1.jpg',
            uploadStatus: MediaUploadStatus.uploaded,
          ),
        ]);
        await tester.pump();

        expect(find.byType(AddPropertyLoading), findsNothing);
        expect(find.byIcon(Icons.check), findsOneWidget);

        mediaCubit.seedImages(const [
          UploadedImageModel(
            id: '1',
            localPath: '/local/1.jpg',
            fileName: '1.jpg',
            uploadStatus: MediaUploadStatus.failed,
            errorMessage: 'فشل الرفع',
          ),
        ]);
        await tester.pump();

        expect(find.byType(AddPropertyLoading), findsNothing);
        expect(find.byIcon(Icons.error_outline), findsOneWidget);
      },
    );

    testWidgets(
      'Step 4 publishing shows AddPropertyLoading, ignores repeat/back taps, handles failure and success',
      (tester) async {
        _setPhoneViewport(tester);
        final repo = _FakeAddPropertyRepository();
        final basicCubit = BasicInfoCubit(repository: repo)
          ..saveBasicInfo(title: 'شقة في الشيخ زايد')
          ..selectPropertyType(
            const FilterOptionModel(
              id: 'a1000000-0000-0000-0000-000000000001',
              name: 'شقة',
            ),
          )
          ..selectPurpose(PropertyPurpose.sale);

        final governorate = AddPropertyMockData.governorates.first;
        final city = AddPropertyMockData.citiesOf(governorate.id).first;
        final detailsCubit = PropertyDetailsCubit()
          ..selectGovernorate(governorate)
          ..selectCity(city)
          ..saveDetails(
            areaSqm: 140,
            bedrooms: 3,
            bathrooms: 2,
            description: 'وصف العقار التجريبي',
            propertyAddress: 'شارع النيل',
          );

        final mediaCubit = _SeedableMediaCubit(repository: repo)
          ..seedImages(
            List.generate(
              5,
              (i) => UploadedImageModel(
                id: 'img-$i',
                localPath: '/local/$i.jpg',
                fileName: '$i.jpg',
              ),
            ),
          );

        final pricingCubit = PropertyPricingCubit();
        final addCubit = AddPropertyCubit(repository: repo);

        addTearDown(() async {
          await basicCubit.close();
          await detailsCubit.close();
          await mediaCubit.close();
          await pricingCubit.close();
          await addCubit.close();
        });

        final createCompleter = Completer<AddPropertyResponseModel>();
        repo.createCompleter = createCompleter;

        await tester.pumpWidget(
          _wrapApp(
            MultiBlocProvider(
              providers: [
                BlocProvider.value(value: basicCubit),
                BlocProvider.value(value: detailsCubit),
                BlocProvider<PropertyMediaCubit>.value(value: mediaCubit),
                BlocProvider.value(value: pricingCubit),
                BlocProvider.value(value: addCubit),
              ],
              child: const AddPropertyPricingView(),
            ),
          ),
        );
        await tester.pump();

        await tester.enterText(find.byType(TextFormField), '2500000');
        await tester.pump();

        await tester.ensureVisible(find.text('نشر الإعلان'));
        await tester.tap(find.text('نشر الإعلان'));
        await tester.pump();

        // Loading started in AddPropertyNavButtons.
        expect(repo.createCalls, 1);
        expect(find.byType(AddPropertyLoading), findsOneWidget);
        expect(find.byType(CircularProgressIndicator), findsNothing);
        expect(find.text('نشر الإعلان'), findsNothing);

        // Repeat tap on loading button and tap on Previous are ignored while publishing.
        await tester.tap(find.byType(AddPropertyLoading));
        await tester.tap(find.text('السابق'));
        await tester.pump();
        expect(repo.createCalls, 1);
        expect(find.byType(AddPropertyPricingView), findsOneWidget);

        // Failure stops loading and re-enables publish button.
        createCompleter.completeError(Exception('Network error'));
        await tester.pumpAndSettle();

        expect(find.byType(AddPropertyLoading), findsNothing);
        expect(find.text('نشر الإعلان'), findsOneWidget);

        // Retry succeeds and stops loading with success dialog.
        repo.createCompleter = null;
        await tester.tap(find.text('نشر الإعلان'));
        await tester.pumpAndSettle();

        expect(repo.createCalls, 2);
        expect(repo.uploadCalls, 5);
        expect(repo.statusPatchCalls, 1);
        expect(find.byType(AddPropertyLoading), findsNothing);
        expect(find.text('تمت إضافة العقار بنجاح'), findsOneWidget);
      },
    );
  });
}
