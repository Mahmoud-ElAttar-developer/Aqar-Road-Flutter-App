import 'package:flutter_test/flutter_test.dart';
import 'package:real_estate_app/features/edit_property/presentation/validators/edit_property_validator.dart';
import 'package:real_estate_app/features/edit_property/presentation/view_models/edit_property/edit_property_state.dart';
import 'package:real_estate_app/features/property/data/models/property_purpose.dart';
import 'package:real_estate_app/features/search/data/models/filter_option_model.dart';

void main() {
  group('EditPropertyValidator', () {
    test('accepts complete values and leaves optional fields optional', () {
      final errors = EditPropertyValidator.validate(_validState());

      expect(errors, isEmpty);
    });

    test('returns the first missing field in form order', () {
      final errors = EditPropertyValidator.validate(const EditPropertyState());

      expect(errors.keys.first, EditPropertyField.title);
      expect(errors[EditPropertyField.title], 'أدخل عنوان العقار');
      expect(errors[EditPropertyField.description], 'أدخل وصف العقار');
    });

    test('requires rent period only for rental properties', () {
      final saleErrors = EditPropertyValidator.validate(
        _validState().copyWith(clearRentPeriod: true),
      );
      final rentErrors = EditPropertyValidator.validate(
        _validState().copyWith(
          purpose: PropertyPurpose.rent,
          clearRentPeriod: true,
        ),
      );

      expect(saleErrors.containsKey(EditPropertyField.rentPeriod), isFalse);
      expect(rentErrors[EditPropertyField.rentPeriod], 'اختر مدة الإيجار');
    });

    test('rejects purposes not offered by the Edit Property form', () {
      final errors = EditPropertyValidator.validate(
        _validState().copyWith(purpose: PropertyPurpose.shared),
      );

      expect(errors[EditPropertyField.purpose], 'اختر غرض العقار');
    });

    test(
      'rejects non-positive price, area, room counts and invalid postal code',
      () {
        final errors = EditPropertyValidator.validate(
          _validState().copyWith(
            price: 0,
            areaSize: 0,
            bedroomsCount: 0,
            bathroomsCount: 0,
            postalCode: '1234',
          ),
        );

        expect(
          errors[EditPropertyField.price],
          'يجب أن تكون القيمة أكبر من صفر',
        );
        expect(
          errors[EditPropertyField.areaSize],
          'يجب أن تكون القيمة أكبر من صفر',
        );
        expect(
          errors[EditPropertyField.bedrooms],
          'يجب أن يكون العدد أكبر من صفر',
        );
        expect(
          errors[EditPropertyField.bathrooms],
          'يجب أن يكون العدد أكبر من صفر',
        );
        expect(
          errors[EditPropertyField.postalCode],
          'الرمز البريدي يجب أن يتكون من 5 أرقام',
        );
      },
    );

    test(
      'requires a governorate without inferring it from a selected city',
      () {
        final state = _validState().copyWith(clearGovernorate: true);
        final errors = EditPropertyValidator.validate(state);

        expect(state.city?.name, 'مدينة نصر');
        expect(errors[EditPropertyField.governorate], 'اختر المحافظة');
      },
    );

    test('requires configured currency and area unit options', () {
      final errors = EditPropertyValidator.validate(
        _validState().copyWith(currency: 'UNKNOWN', areaUnit: 'UNKNOWN'),
      );

      expect(errors[EditPropertyField.currency], 'اختر العملة');
      expect(errors[EditPropertyField.areaUnit], 'اختر وحدة المساحة');
    });
  });
}

EditPropertyState _validState() {
  return const EditPropertyState(
    title: 'عنوان العقار',
    description: 'وصف العقار',
    propertyType: FilterOptionModel(id: 'apartment', name: 'شقة'),
    purpose: PropertyPurpose.sale,
    price: 100000,
    currency: 'EGP',
    areaSize: 100,
    areaUnit: 'SquareMeter',
    bedroomsCount: 2,
    bathroomsCount: 1,
    country: 'مصر',
    governorate: FilterOptionModel(id: '1', name: 'القاهرة'),
    city: FilterOptionModel(id: '101', name: 'مدينة نصر'),
    address: 'شارع التحرير',
    postalCode: '12345',
  );
}
