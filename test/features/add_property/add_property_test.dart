import 'package:flutter/services.dart';
import 'package:geolocator/geolocator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image_picker/image_picker.dart';
import 'package:latlong2/latlong.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:real_estate_app/core/di/injection_container.dart';
import 'package:real_estate_app/features/property/data/models/property_purpose.dart';
import 'package:real_estate_app/features/search/data/models/filter_option_model.dart';
import 'package:real_estate_app/features/add_property/data/models/add_property_request_model.dart';
import 'package:real_estate_app/features/add_property/data/models/add_property_response_model.dart';
import 'package:real_estate_app/features/add_property/data/models/property_media_model.dart';
import 'package:real_estate_app/features/add_property/data/repositories/add_property_repository.dart';
import 'package:real_estate_app/features/add_property/presentation/view_models/basic_info/basic_info_cubit.dart';
import 'package:real_estate_app/features/add_property/presentation/view_models/property_details/property_details_cubit.dart';
import 'package:real_estate_app/features/add_property/presentation/view_models/property_media/property_media_cubit.dart';
import 'package:real_estate_app/features/add_property/presentation/view_models/property_pricing/property_pricing_cubit.dart';
import 'package:real_estate_app/features/add_property/presentation/view_models/property_location/property_location_cubit.dart';
import 'package:real_estate_app/features/add_property/presentation/view_models/add_property/add_property_cubit.dart';
import 'package:real_estate_app/features/add_property/presentation/views/add_property_basic_info_view.dart';
import 'package:real_estate_app/features/add_property/presentation/widgets/add_property_nav_buttons.dart';
import 'package:real_estate_app/features/add_property/presentation/widgets/details_form.dart';
import 'package:real_estate_app/features/add_property/presentation/widgets/basic_info_form.dart';
import 'package:real_estate_app/features/add_property/presentation/widgets/pricing_card.dart';

const type = FilterOptionModel(
  id: '12345678-1234-1234-1234-123456789abc',
  name: 'Apartment',
);

class _Repo extends Fake implements AddPropertyRepository {
  int loads = 0;
  bool failTypes = false, failStatus = false;
  String? failFile;
  final requests = <AddPropertyRequestModel>[];
  final files = <String>[];
  final statuses = <String>[];
  @override
  Future<List<FilterOptionModel>> getActivePropertyTypes() async {
    loads++;
    if (failTypes) throw Exception();
    return [type];
  }

  @override
  Future<AddPropertyResponseModel> createProperty(
    AddPropertyRequestModel request,
  ) async {
    requests.add(request);
    return AddPropertyResponseModel.fromJson({
      ...request.toJson(),
      'id': 'one',
      'publicationState': 'Draft',
    });
  }

  @override
  Future<PropertyMediaModel> uploadPropertyMedia({
    required String propertyId,
    required String filePath,
    String? fileName,
  }) async {
    files.add('$propertyId/$filePath');
    if (filePath == failFile) throw Exception();
    return PropertyMediaModel(
      id: filePath,
      type: 'image',
      url: 'https://example.org/$filePath',
    );
  }

  @override
  Future<void> updatePropertyStatus({
    required String propertyId,
    required String targetStatus,
    String? reason,
  }) async {
    statuses.add('$propertyId/$targetStatus');
    if (failStatus) throw Exception();
  }
}

class _File extends Fake implements XFile {
  _File(this.path, [this.size = 512]);
  @override
  final String path;
  final int size;
  @override
  String get name => path;
  @override
  Future<int> length() async => size;
}

class _Picker extends Fake implements ImagePicker {
  List<XFile> files = List.generate(5, (i) => _File('$i.jpg'));
  int calls = 0;
  @override
  Future<List<XFile>> pickMultiImage({
    double? maxWidth,
    double? maxHeight,
    int? imageQuality,
    int? limit,
    bool requestFullMetadata = true,
  }) async {
    calls++;
    return files;
  }
}

class _Location extends GeolocatorPlatform {
  bool enabled = false;
  LocationPermission permission = LocationPermission.denied;
  @override
  Future<bool> isLocationServiceEnabled() async => enabled;
  @override
  Future<LocationPermission> checkPermission() async => permission;
  @override
  Future<LocationPermission> requestPermission() async => permission;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late _Repo repo;
  late _Picker picker;
  late BasicInfoCubit basic;
  late PropertyDetailsCubit details;
  late PropertyMediaCubit media;
  late PropertyPricingCubit pricing;
  late AddPropertyCubit publish;
  setUp(() {
    repo = _Repo();
    picker = _Picker();
    basic = BasicInfoCubit(repository: repo);
    details = PropertyDetailsCubit();
    media = PropertyMediaCubit(repository: repo, imagePicker: picker);
    pricing = PropertyPricingCubit();
    publish = AddPropertyCubit(repository: repo);
  });
  tearDown(() async {
    await Future.wait([
      basic.close(),
      details.close(),
      media.close(),
      pricing.close(),
      publish.close(),
    ]);
  });
  test('type API fallback, loaded choices, rent reset and disposal', () async {
    final initial = basic.state.propertyTypes;
    repo.failTypes = true;
    await basic.loadOptions();
    expect(basic.state.propertyTypes, same(initial));
    repo.failTypes = false;
    await basic.loadOptions();
    expect(basic.state.propertyTypes.single, same(type));
    basic
      ..selectPurpose(PropertyPurpose.rent)
      ..selectRentPeriod('Monthly')
      ..selectPurpose(PropertyPurpose.sale);
    expect(basic.state.rentPeriod, isNull);
    final pending = basic.loadOptions();
    await basic.close();
    await pending;
  });
  test('dependent selections and location confirmation', () {
    details
      ..selectGovernorate(details.governorates.first)
      ..selectCountry('مصر');
    expect(details.state.governorate, isNull);
    details.selectCity(details.state.cities.first);
    details.selectDistrict(details.state.districts.first);
    details.selectCity(details.state.cities.last);
    expect(details.state.district, isNull);
    details.selectFinishing(details.state.finishingTypes.first);
    expect(details.state.finishing, same(details.state.finishingTypes.first));
    final map = PropertyLocationCubit();
    addTearDown(map.close);
    expect(map.confirmLocation(), isNull);
    expect(map.state.errorMessage, isNotNull);
    const point = LatLng(30, 31);
    map.selectLocation(point);
    expect(map.confirmLocation(), point);
    details.saveLocation(latitude: 30, longitude: 31);
    expect(details.state.longitude, 31);
    details.clearLocation();
    expect(details.state.latitude, isNull);
  });
  test(
    'picker filters duplicates, extension, size, limits and removal',
    () async {
      picker.files = [
        _File('a.jpeg'),
        _File('a.jpeg'),
        _File('b.gif'),
        _File('huge.png', 11 * 1024 * 1024),
        _File('c.webp'),
      ];
      await Future.wait([media.pickImages(), media.pickImages()]);
      expect(picker.calls, 1);
      expect(media.state.images.length, 2);
      expect(media.state.hasMinImages, isFalse);
      media.removeImage(media.state.images.first.id);
      expect(media.state.images.single.fileName, 'c.webp');
      picker.files = List.generate(21, (i) => _File('$i.png'));
      await media.pickImages();
      expect(media.state.images.length, 20);
      await media.pickImages();
      expect(picker.calls, 2);
    },
  );
  test('saving the same price or clearing twice emits only changes', () async {
    final emissions = expectLater(
      pricing.stream.map((s) => s.price),
      emitsInOrder([1000.0, null, emitsDone]),
    );
    pricing
      ..savePrice('')
      ..savePrice('1000')
      ..savePrice('1,000')
      ..savePrice('')
      ..savePrice('0');
    await pricing.close();
    await emissions;
  });

  test('pricing preserves large values and compares options by ID', () {
    for (final bad in [null, '١٢٣', '۱۲۳', '+2', '1e3', '1,,000', '9' * 400]) {
      expect(PropertyPricingCubit.parsePriceText(bad), isNull);
    }
    pricing.savePrice('999999999999999');
    expect(pricing.state.formattedPrice, '999,999,999,999,999');
    expect(pricing.state.priceInWords, contains('تريليون'));
    final options = pricing.state.availablePaymentOptions;
    pricing
      ..togglePaymentOption(options.first)
      ..togglePaymentOption(options.last)
      ..togglePaymentOption(
        FilterOptionModel(id: options.first.id, name: 'copy'),
      );
    expect(pricing.state.paymentOptions, {options.last});
  });

  test('pricing parser, Arabic words, switches, options and clear', () {
    for (final bad in ['0', '-5', '1,23', '1.3', 'abc', '']) {
      expect(PropertyPricingCubit.parsePriceText(bad), isNull);
    }
    pricing
      ..savePrice('12,345')
      ..setNegotiable(true)
      ..setIncludesMaintenanceAndGarage(true);
    expect(pricing.state.formattedPrice, '12,345');
    expect(pricing.state.priceInWords, contains('فقط'));
    expect(
      pricing.state.isNegotiable && pricing.state.includesMaintenanceAndGarage,
      isTrue,
    );
    final option = pricing.state.availablePaymentOptions.first;
    pricing.togglePaymentOption(option);
    expect(pricing.state.paymentOptions, contains(option));
    pricing
      ..togglePaymentOption(option)
      ..savePrice('');
    expect(pricing.state.paymentOptions, isEmpty);
    expect(pricing.state.price, isNull);
  });
  test(
    'publishing validates snapshots and retries only failed stages',
    () async {
      Future<void> submit() => publish.publishProperty(
        basic: basic.state,
        details: details.state,
        pricing: pricing.state,
        media: media,
      );
      await submit();
      expect(publish.state.publishError, isNotNull);
      basic
        ..selectPropertyType(type)
        ..selectPurpose(PropertyPurpose.rent)
        ..selectRentPeriod('Monthly')
        ..saveBasicInfo(title: ' A ');
      details
        ..selectCity(details.state.cities.first)
        ..selectGovernorate(details.governorates.first)
        ..saveLocation(latitude: 30, longitude: 31)
        ..saveDetails(
          areaSqm: 90,
          bedrooms: 2,
          bathrooms: 1,
          propertyAddress: 'Street',
          description: 'Nice',
        );
      pricing.savePrice('1,000');
      await submit();
      expect(repo.requests, isEmpty);
      await media.pickImages();
      repo.failFile = '2.jpg';
      await Future.wait([submit(), submit()]);
      expect(repo.files.length, 5);
      expect(media.state.uploadedImagesCount, 4);
      expect(await media.uploadMediaForProperty('different'), isFalse);
      expect(publish.state.publishedProperty?.id, 'one');
      media.removeImage(media.state.images.first.id);
      expect(media.state.images.length, 5);
      repo
        ..failFile = null
        ..failStatus = true;
      await submit();
      expect(publish.state.isPublished, isFalse);
      expect(repo.files.last, 'one/2.jpg');
      repo.failStatus = false;
      await submit();
      await submit();
      expect(publish.state.isPublished, isTrue);
      expect(repo.statuses, ['one/PendingReview', 'one/PendingReview']);
      expect(repo.files.length, 6);
      expect(repo.requests.single.toJson(), {
        'title': 'A',
        'description': 'Nice',
        'propertyTypeId': type.id,
        'purpose': 'Rent',
        'price': 1000,
        'currency': 'EGP',
        'rentPeriod': 'Monthly',
        'areaSize': 90,
        'areaUnit': 'SquareMeter',
        'bedroomsCount': 2,
        'bathroomsCount': 1,
        'address': 'Street',
        'city': details.state.city!.name,
        'state': details.state.governorate!.name,
        'country': 'Egypt',
        'postalCode': null,
        'latitude': 30,
        'longitude': 31,
      });
    },
  );

  test('location service and permission failures finish loading', () async {
    final previous = GeolocatorPlatform.instance;
    final platform = _Location();
    GeolocatorPlatform.instance = platform;
    addTearDown(() {
      GeolocatorPlatform.instance = previous;
    });
    final map = PropertyLocationCubit();
    addTearDown(map.close);
    await map.getCurrentLocation();
    expect(map.state.errorMessage, contains('خدمة'));
    platform.enabled = true;
    await map.getCurrentLocation();
    expect(map.state.errorMessage, contains('تسمحي'));
    platform.permission = LocationPermission.deniedForever;
    await map.getCurrentLocation();
    expect(map.state.errorMessage, contains('إعدادات'));
    expect(map.state.isGettingLocation, isFalse);
  });
  testWidgets('flow providers, system back, validation and fresh disposal', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    await setupDependencies();
    addTearDown(getIt.reset);
    await getIt.unregister<AddPropertyRepository>();
    getIt.registerSingleton<AddPropertyRepository>(repo);
    final map1 = getIt<PropertyLocationCubit>();
    final map2 = getIt<PropertyLocationCubit>();
    expect(map1, isNot(same(map2)));
    await map1.close();
    await map2.close();
    await getIt.unregister<PropertyMediaCubit>();
    getIt.registerFactory<PropertyMediaCubit>(
      () => PropertyMediaCubit(repository: repo, imagePicker: picker),
    );
    await tester.runAsync(() async {
      for (final weight in [
        'Regular',
        'Medium',
        'SemiBold',
        'Bold',
        'ExtraBold',
      ]) {
        await (FontLoader(
          'Cairo$weight',
        )..addFont(rootBundle.load('assets/fonts/Cairo-$weight.ttf'))).load();
      }
    });
    tester.view.physicalSize = const Size(1170, 2532);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(390, 844),
        builder: (_, child) => MaterialApp(
          builder: (context, child) =>
              Directionality(textDirection: TextDirection.rtl, child: child!),
          theme: ThemeData(platform: TargetPlatform.iOS),
          home: const AddPropertyBasicInfoView(),
        ),
      ),
    );
    await tester.pumpAndSettle();
    AddPropertyNavButtons nav() => tester.widget<AddPropertyNavButtons>(
      find.byType(AddPropertyNavButtons),
    );
    Future<void> next() async {
      nav().onNext();
      await tester.pumpAndSettle();
    }

    Future<void> back() async {
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
    }

    final ctx = tester.element(find.byType(BasicInfoForm));
    final b = ctx.read<BasicInfoCubit>();
    final d = ctx.read<PropertyDetailsCubit>();
    final m = ctx.read<PropertyMediaCubit>();
    final pr = ctx.read<PropertyPricingCubit>();
    final pub = ctx.read<AddPropertyCubit>();
    await next();
    expect(find.byType(BasicInfoForm), findsOneWidget);
    tester
            .widget<BasicInfoForm>(find.byType(BasicInfoForm))
            .titleController
            .text =
        'House';
    b
      ..selectPropertyType(type)
      ..selectPurpose(PropertyPurpose.sale);
    await next();
    DetailsForm form() => tester.widget<DetailsForm>(find.byType(DetailsForm));
    form().addressController.text = 'Address';
    await back();
    await next();
    expect(form().addressController.text, 'Address');
    d
      ..selectGovernorate(d.governorates.first)
      ..selectCity(d.state.cities.first);
    d.selectDistrict(d.state.districts.first);
    d.saveLocation(latitude: 30, longitude: 31);
    form().areaController.text = '100';
    form().bedroomsController.text = '2';
    form().bathroomsController.text = '1';
    form().descriptionController.text = 'Description';
    await tester.pumpAndSettle();
    await next();
    await m.pickImages();
    await tester.pump();
    await tester.enterText(find.byType(EditableText), 'bad');
    await next();
    expect(find.byType(PricingCard), findsNothing);
    await tester.enterText(find.byType(EditableText), 'https://example.org');
    await next();
    // Replay edits against the actual field, including its cursor handling.
    final formatters = tester
        .widget<TextField>(find.byType(TextField))
        .inputFormatters!;
    TextEditingValue value(String text, [int? cursor]) => TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(offset: cursor ?? text.length),
    );
    TextEditingValue edit(TextEditingValue old, TextEditingValue next) =>
        formatters.fold(next, (v, f) => f.formatEditUpdate(old, v));
    final empty = value('');
    const pricingGroup = {
      12: '999,999,999,999',
      13: '9,999,999,999,999',
      15: '999,999,999,999,999',
    };
    for (final digits in [12, 13, 15]) {
      final raw = '9' * digits;
      final grouped = pricingGroup[digits]!;
      expect(edit(empty, value(raw)), value(grouped));
    }
    for (final bad in [
      '9' * 16,
      '1,23',
      '1,,000',
      '12a3',
      '-1',
      '١٢٣',
      '1,000,000,000,000',
    ]) {
      expect(edit(empty, value(bad)), empty);
    }
    expect(edit(empty, value('12,345')), value('12,345'));
    expect(edit(value('999'), value('9999')), value('9,999'));
    expect(edit(value('1,234'), value('1,23')), value('123'));
    expect(edit(value('12,345', 5), value('12,35', 4)), value('1,235', 4));
    final selected = const TextEditingValue(
      text: '12,345',
      selection: TextSelection(baseOffset: 1, extentOffset: 4),
    );
    expect(edit(selected, value('1945', 2)), value('1,945', 3));
    expect(edit(selected, value('1x45', 2)), selected);
    expect(
      edit(value('999,999,999,999'), value('999,999,999,9999')),
      value('999,999,999,999'),
    );
    expect(
      edit(value('999,999,999,999,999'), value('999,999,999,999,99')),
      value('99,999,999,999,999'),
    );
    expect(edit(value('1'), empty), empty);
    final publishButtons = nav();
    await tester.enterText(find.byType(EditableText), '12345');
    await tester.pump();
    expect(pr.state.price, 12345);
    expect(nav(), same(publishButtons));
    for (final tile in tester.widgetList<SwitchListTile>(
      find.byType(SwitchListTile),
    )) {
      tile.onChanged!(true);
      tile.onChanged!(true);
    }
    expect(
      pr.state.isNegotiable && pr.state.includesMaintenanceAndGarage,
      isTrue,
    );
    pr.togglePaymentOption(pr.state.availablePaymentOptions.first);
    await tester.dragFrom(const Offset(389, 300), const Offset(-380, 0));
    await tester.pumpAndSettle();
    expect(find.byType(PricingCard), findsNothing);
    expect(m.state.videoUrl, 'https://example.org');
    nav().onPrevious!();
    await tester.pumpAndSettle();
    expect(d.state.latitude, 30);
    await next();
    expect(m.state.images.length, 5);
    await next();
    expect(
      tester.widget<PricingCard>(find.byType(PricingCard)).priceController.text,
      '12,345',
    );
    expect(pr.state.paymentOptions.length, 1);
    expect(repo.loads, 1);
    tester.widget<PricingCard>(find.byType(PricingCard)).priceController.text =
        '98,765';
    await next();
    expect(repo.requests.single.price, 98765);
    expect(repo.requests.length, 1);
    expect(pub.state.isPublished, isTrue);
    await tester.pumpWidget(const SizedBox());
    await tester.pump();
    expect([b, d, m, pr, pub].every((c) => c.isClosed), isTrue);
    await tester.pumpWidget(
      const MaterialApp(home: AddPropertyBasicInfoView()),
    );
    await tester.pumpAndSettle();
    final fresh = tester.element(find.byType(BasicInfoForm));
    expect(fresh.read<BasicInfoCubit>().state.title, isEmpty);
    expect(fresh.read<PropertyDetailsCubit>().state.propertyAddress, isEmpty);
    expect(fresh.read<PropertyMediaCubit>().state.images, isEmpty);
    expect(fresh.read<PropertyPricingCubit>().state.price, isNull);
    expect(fresh.read<AddPropertyCubit>().state.publishedProperty, isNull);
    expect(repo.loads, 2);
  });
}
