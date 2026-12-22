import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:real_estate_app/core/errors/failures.dart';
import 'package:real_estate_app/features/edit_property/data/models/edit_property_details_model.dart';
import 'package:real_estate_app/features/edit_property/data/models/edit_property_update_request_model.dart';
import 'package:real_estate_app/features/edit_property/data/repositories/edit_property_repository.dart';
import 'package:real_estate_app/features/edit_property/presentation/view_models/edit_property/edit_property_cubit.dart';
import 'package:real_estate_app/features/edit_property/presentation/view_models/edit_property/edit_property_state.dart';
import 'package:real_estate_app/features/property/data/models/property_purpose.dart';
import 'package:real_estate_app/features/search/data/models/filter_option_model.dart';

class _FakeEditPropertyRepository implements EditPropertyRepository {
  _FakeEditPropertyRepository({
    this.details = _completeDetails,
    this.propertyTypes = const [
      FilterOptionModel(id: 'real-type-1', name: 'فيلا'),
    ],
  });

  EditPropertyDetailsModel details;
  List<FilterOptionModel> propertyTypes;
  Completer<void>? updateCompleter;
  Object? updateError;
  int updateCalls = 0;
  EditPropertyUpdateRequestModel? lastRequest;

  @override
  Future<EditPropertyDetailsModel> getPropertyDetails(String propertyId) async {
    expect(propertyId, 'property-1');
    return details;
  }

  @override
  Future<List<FilterOptionModel>> getActivePropertyTypes() async =>
      propertyTypes;

  @override
  Future<void> updateProperty({
    required String propertyId,
    required EditPropertyUpdateRequestModel request,
  }) async {
    expect(propertyId, 'property-1');
    updateCalls++;
    lastRequest = request;
    if (updateError case final error?) throw error;
    await updateCompleter?.future;
  }
}

const _completeDetails = EditPropertyDetailsModel(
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

void main() {
  test('matches property type only by the server ID', () async {
    final repository = _FakeEditPropertyRepository();
    final cubit = EditPropertyCubit(
      propertyId: 'property-1',
      repository: repository,
    );
    addTearDown(cubit.close);

    await cubit.loadProperty();

    expect(cubit.state.status, EditPropertyStatus.loaded);
    expect(cubit.state.propertyType?.id, 'real-type-1');
    expect(cubit.state.propertyTypeOptions.single.id, 'real-type-1');
  });

  test(
    'leaves absent GET values empty and requires a real type selection',
    () async {
      final repository = _FakeEditPropertyRepository(
        details: const EditPropertyDetailsModel(
          title: 'منزل',
          description: 'وصف العقار',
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
          postalCode: '12345',
        ),
      );
      final cubit = EditPropertyCubit(
        propertyId: 'property-1',
        repository: repository,
      );
      addTearDown(cubit.close);

      await cubit.loadProperty();

      expect(cubit.state.propertyType, isNull);
      expect(cubit.state.country, isEmpty);
      expect(cubit.state.currency, isEmpty);
      expect(cubit.state.address, isEmpty);
      expect(cubit.validateFields(), EditPropertyField.propertyType);
      await cubit.saveProperty();
      expect(repository.updateCalls, 0);
    },
  );

  test('uses the matched API type ID in the details PUT', () async {
    final repository = _FakeEditPropertyRepository();
    final cubit = EditPropertyCubit(
      propertyId: 'property-1',
      repository: repository,
    );
    addTearDown(cubit.close);
    await cubit.loadProperty();

    await cubit.saveProperty();

    expect(cubit.state.saveStatus, EditPropertySaveStatus.succeeded);
    expect(repository.lastRequest?.propertyTypeId, 'real-type-1');
    expect(repository.lastRequest?.purpose, PropertyPurpose.sale);
    expect(repository.lastRequest?.postalCode, '12345');
  });

  test(
    'prevents duplicate updates and preserves values after a 422 failure',
    () async {
      final repository = _FakeEditPropertyRepository()
        ..updateCompleter = Completer<void>();
      final cubit = EditPropertyCubit(
        propertyId: 'property-1',
        repository: repository,
      );
      addTearDown(cubit.close);
      await cubit.loadProperty();

      final firstSave = cubit.saveProperty();
      await Future<void>.delayed(Duration.zero);
      final secondSave = cubit.saveProperty();
      expect(repository.updateCalls, 1);
      repository.updateCompleter!.complete();
      await Future.wait([firstSave, secondSave]);
      expect(cubit.state.saveStatus, EditPropertySaveStatus.succeeded);

      repository
        ..updateCompleter = null
        ..updateError = const Failure(
          message: 'Not allowed',
          statusCode: 422,
          code: 'Property.UpdateNotAllowed',
        );
      await cubit.saveProperty();

      expect(cubit.state.saveStatus, EditPropertySaveStatus.failed);
      expect(
        cubit.state.saveErrorMessage,
        'لا يمكن تعديل العقارات الموقوفة أو المؤرشفة',
      );
      expect(cubit.state.title, 'منزل محفوظ');
      expect(cubit.state.propertyType?.id, 'real-type-1');
      expect(repository.updateCalls, 2);
    },
  );
}
