import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:real_estate_app/core/constants/api_constants.dart';
import 'package:real_estate_app/core/network/app_interceptors.dart';
import 'package:real_estate_app/core/network/dio_client.dart';
import 'package:real_estate_app/core/services/token_storage.dart';
import 'package:real_estate_app/features/edit_property/data/datasources/edit_property_remote_data_source.dart';
import 'package:real_estate_app/features/edit_property/data/models/edit_property_update_request_model.dart';
import 'package:real_estate_app/features/property/data/models/property_purpose.dart';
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

Future<DioClient> _createClient(
  Future<ResponseBody> Function(RequestOptions options) handler,
) async {
  SharedPreferences.setMockInitialValues({});
  final preferences = await SharedPreferences.getInstance();
  final client = DioClient(
    AppInterceptors(
      TokenStorage(preferences),
      AuthSessionManager(),
      baseUrl: ApiConstants.baseUrl,
    ),
    baseUrl: ApiConstants.baseUrl,
  );
  client.dio.httpClientAdapter = _FakeHttpClientAdapter(handler);
  return client;
}

ResponseBody _jsonResponse(Object body, int statusCode) =>
    ResponseBody.fromString(
      jsonEncode(body),
      statusCode,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );

void main() {
  test('loads GET values without manufacturing absent fields', () async {
    late RequestOptions requestOptions;
    final client = await _createClient((options) async {
      requestOptions = options;
      return _jsonResponse({
        'id': 'property-1',
        'title': 'منزل',
        'description': 'وصف',
        'classification': {
          'propertyTypeId': 'type-42',
          'propertyTypeName': 'فيلا',
          'purpose': 'Sale',
        },
        'pricing': {'price': 2500000, 'currency': 'EGP'},
        'areaSize': 120,
        'areaUnit': 'SquareMeter',
        'bedroomsCount': 3,
        'bathroomsCount': 2,
        'location': {
          'address': 'شارع النيل',
          'city': 'الجيزة',
          'state': 'الجيزة',
          'country': 'مصر',
        },
      }, 200);
    });
    addTearDown(() => client.dio.close(force: true));

    final details = await EditPropertyRemoteDataSource(client)
        .getPropertyDetails('property-1');

    expect(requestOptions.method, 'GET');
    expect(requestOptions.path, '/api/Properties/property-1');
    expect(details.propertyTypeId, 'type-42');
    expect(details.propertyTypeName, 'فيلا');
    expect(details.purpose, PropertyPurpose.sale);
    expect(details.postalCode, isNull);
    expect(details.rentPeriod, isNull);
  });

  test('sends a details-only PUT and accepts an empty 204 response', () async {
    late RequestOptions requestOptions;
    final client = await _createClient((options) async {
      requestOptions = options;
      return ResponseBody.fromString('', 204);
    });
    addTearDown(() => client.dio.close(force: true));

    const request = EditPropertyUpdateRequestModel(
      title: 'منزل',
      description: 'وصف',
      propertyTypeId: 'type-42',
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

    await EditPropertyRemoteDataSource(client)
        .updateProperty(propertyId: 'property-1', request: request);

    expect(requestOptions.method, 'PUT');
    expect(requestOptions.path, '/api/Properties/property-1');
    expect(requestOptions.data, request.toJson());
    final requestBody = Map<String, dynamic>.from(requestOptions.data as Map);
    expect(requestBody.containsKey('neighborhood'), isFalse);
    expect(requestBody.containsKey('localImages'), isFalse);
  });
}
