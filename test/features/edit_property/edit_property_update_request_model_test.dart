import 'package:flutter_test/flutter_test.dart';
import 'package:real_estate_app/features/edit_property/data/models/edit_property_update_request_model.dart';
import 'package:real_estate_app/features/property/data/models/property_purpose.dart';

void main() {
  test('serializes only the confirmed details candidate fields', () {
    const request = EditPropertyUpdateRequestModel(
      title: 'منزل',
      description: 'وصف',
      propertyTypeId: 'api-type-42',
      purpose: PropertyPurpose.sale,
      price: 2500000,
      currency: 'EGP',
      rentPeriod: null,
      areaSize: 120,
      areaUnit: 'SquareMeter',
      bedroomsCount: 3,
      bathroomsCount: 2,
      address: 'شارع النيل',
      city: 'الجيزة',
      state: 'الجيزة',
      country: 'مصر',
      postalCode: '12345',
      latitude: null,
      longitude: null,
    );

    final json = request.toJson();

    expect(json, {
      'title': 'منزل',
      'description': 'وصف',
      'propertyTypeId': 'api-type-42',
      'purpose': 'Sale',
      'price': 2500000,
      'currency': 'EGP',
      'rentPeriod': null,
      'areaSize': 120,
      'areaUnit': 'SquareMeter',
      'bedroomsCount': 3,
      'bathroomsCount': 2,
      'address': 'شارع النيل',
      'city': 'الجيزة',
      'state': 'الجيزة',
      'country': 'مصر',
      'postalCode': '12345',
      'latitude': null,
      'longitude': null,
    });
    expect(json.containsKey('neighborhood'), isFalse);
    expect(json.containsKey('images'), isFalse);
    expect(json.containsKey('videoLink'), isFalse);
    expect(json.containsKey('floor'), isFalse);
    expect(json.containsKey('isNegotiable'), isFalse);
  });
}
