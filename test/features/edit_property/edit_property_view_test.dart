import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:real_estate_app/features/edit_property/data/models/edit_property_details_model.dart';
import 'package:real_estate_app/features/edit_property/data/models/edit_property_update_request_model.dart';
import 'package:real_estate_app/features/edit_property/data/repositories/edit_property_repository.dart';
import 'package:real_estate_app/features/edit_property/presentation/models/edit_property_server_image.dart';
import 'package:real_estate_app/features/edit_property/presentation/view_models/edit_property/edit_property_media_cubit.dart';
import 'package:real_estate_app/features/edit_property/presentation/views/edit_property_view.dart';
import 'package:real_estate_app/features/property/data/models/property_purpose.dart';
import 'package:real_estate_app/features/search/data/models/filter_option_model.dart';

class _FakeEditPropertyRepository implements EditPropertyRepository {
  Object? updateError;
  int updateCalls = 0;

  @override
  Future<EditPropertyDetailsModel> getPropertyDetails(
    String propertyId,
  ) async => _details;

  @override
  Future<List<FilterOptionModel>> getActivePropertyTypes() async => const [
    FilterOptionModel(id: 'real-type-1', name: 'فيلا'),
  ];

  @override
  Future<void> updateProperty({
    required String propertyId,
    required EditPropertyUpdateRequestModel request,
  }) async {
    updateCalls++;
    if (updateError case final error?) throw error;
  }
}

const _details = EditPropertyDetailsModel(
  title: 'منزل محفوظ',
  description: 'وصف العقار',
  propertyTypeId: 'real-type-1',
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

Widget _wrap(Widget child) => ScreenUtilInit(
  designSize: const Size(390, 844),
  minTextAdapt: true,
  builder: (_, _) => MaterialApp(home: child),
);

void main() {
  testWidgets('uses the save label and preserves the form after an API error', (
    tester,
  ) async {
    final repository = _FakeEditPropertyRepository()
      ..updateError = StateError('failed');
    await tester.pumpWidget(
      _wrap(EditPropertyView(propertyId: 'property-1', repository: repository)),
    );
    await tester.pumpAndSettle();

    expect(find.text('حفظ التغييرات'), findsOneWidget);
    await tester.ensureVisible(find.text('حفظ التغييرات'));
    await tester.tap(find.text('حفظ التغييرات'));
    await tester.pumpAndSettle();

    expect(repository.updateCalls, 1);
    expect(
      find.text('حدث خطأ أثناء تنفيذ الطلب، حاول مرة أخرى'),
      findsOneWidget,
    );
    expect(find.text('حفظ التغييرات'), findsOneWidget);
  });

  testWidgets('keeps pending server-image removals after a details-only save', (
    tester,
  ) async {
    final repository = _FakeEditPropertyRepository();
    final mediaCubit = EditPropertyMediaCubit(
      serverImages: const [
        EditPropertyServerImage(
          id: 'server-image-1',
          url: 'https://example.test/image.jpg',
        ),
      ],
    )..toggleServerImageRemoval('server-image-1');
    addTearDown(mediaCubit.close);

    await tester.pumpWidget(
      _wrap(
        EditPropertyView(
          propertyId: 'property-1',
          repository: repository,
          mediaCubit: mediaCubit,
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('حفظ التغييرات'));
    await tester.tap(find.text('حفظ التغييرات'));
    await tester.pumpAndSettle();

    expect(repository.updateCalls, 1);
    expect(
      find.text('تم حفظ بيانات العقار فقط، ولم يتم حفظ تغييرات الصور'),
      findsOneWidget,
    );
    expect(mediaCubit.state.removedServerImageIds, contains('server-image-1'));
    expect(find.text('حفظ التغييرات'), findsOneWidget);
  });
}
