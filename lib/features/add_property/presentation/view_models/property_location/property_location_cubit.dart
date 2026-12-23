import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:latlong2/latlong.dart';
import 'package:geolocator/geolocator.dart';

import 'property_location_state.dart';

class PropertyLocationCubit extends Cubit<PropertyLocationState> {
  PropertyLocationCubit() : super(const PropertyLocationState());

  final Dio _geocodingDio = Dio(
    BaseOptions(
      baseUrl: 'https://nominatim.openstreetmap.org',
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
      headers: {'User-Agent': 'real_estate_app/1.0'},
    ),
  );

  int _geocodingRequestId = 0;

  void selectLocation(LatLng point) {
    emit(
      PropertyLocationState(
        selectedLocation: point,
        isGettingLocation: state.isGettingLocation,
      ),
    );

    // Get the readable place name after selecting a point.
    unawaited(resolvePlaceName(point));
  }

  Future<String?> resolvePlaceName(LatLng point) async {
    final requestId = ++_geocodingRequestId;

    try {
      final response = await _geocodingDio.get(
        '/reverse',
        queryParameters: {
          'format': 'jsonv2',
          'lat': point.latitude,
          'lon': point.longitude,
          'accept-language': 'ar',
        },
      );

      if (isClosed || requestId != _geocodingRequestId) return null;

      final data = response.data;
      if (data is! Map) return null;

      final address = data['address'];
      String? placeName;

      if (address is Map) {
        final parts =
            [
                  address['neighbourhood'],
                  address['suburb'],
                  address['city'] ?? address['town'] ?? address['village'],
                  address['state'],
                ]
                .where(
                  (value) =>
                      value != null && value.toString().trim().isNotEmpty,
                )
                .map((value) => value.toString().trim())
                .toSet()
                .toList();

        if (parts.isNotEmpty) {
          placeName = parts.join('، ');
        }
      }

      placeName ??= data['display_name']?.toString();

      if (placeName == null || placeName.trim().isEmpty) {
        _error('لم نتمكن من تحديد اسم المكان');
        return null;
      }

      emit(
        PropertyLocationState(
          selectedLocation: point,
          isGettingLocation: state.isGettingLocation,
          placeName: placeName,
        ),
      );

      return placeName;
    } catch (e) {
      if (!isClosed && requestId == _geocodingRequestId) {
        _error('تعذر الحصول على اسم المكان. تأكد من اتصال الإنترنت');
      }

      return null;
    }
  }

  void _error(String message) {
    if (isClosed) return;

    emit(
      PropertyLocationState(
        selectedLocation: state.selectedLocation,
        errorMessage: message,
        isGettingLocation: state.isGettingLocation,
        placeName: state.placeName,
      ),
    );
  }

  Future<PropertyLocationSelection?> confirmLocation() async {
    final point = state.selectedLocation;

    if (point == null) {
      _error('اختار مكان العقار على الخريطة الأول');
      return null;
    }

    String? placeName = state.placeName;

    if (placeName == null || placeName.isEmpty) {
      placeName = await resolvePlaceName(point);
    }

    if (isClosed || placeName == null || placeName.isEmpty) {
      return null;
    }

    return PropertyLocationSelection(point: point, placeName: placeName);
  }

  Future<LatLng?> getCurrentLocation() async {
    if (isClosed || state.isGettingLocation) return null;

    emit(
      PropertyLocationState(
        selectedLocation: state.selectedLocation,
        isGettingLocation: true,
      ),
    );

    try {
      final serviceEnabled = await Geolocator.isLocationServiceEnabled();

      if (isClosed) return null;

      if (!serviceEnabled) {
        _error('من فضلك فعّل خدمة الموقع على الجهاز');
        return null;
      }

      LocationPermission permission = await Geolocator.checkPermission();

      if (isClosed) return null;

      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }

      if (isClosed) return null;

      if (permission == LocationPermission.denied) {
        _error('لازم تسمح للتطبيق باستخدام الموقع');
        return null;
      }

      if (permission == LocationPermission.deniedForever) {
        _error('صلاحية الموقع مرفوضة نهائيًا. فعّليها من إعدادات التطبيق');
        return null;
      }

      final position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
        ),
      );

      final location = LatLng(position.latitude, position.longitude);

      if (isClosed) return null;

      selectLocation(location);
      return location;
    } catch (_) {
      _error('حصلت مشكلة أثناء تحديد الموقع');
      return null;
    } finally {
      if (!isClosed && state.isGettingLocation) {
        emit(
          PropertyLocationState(
            selectedLocation: state.selectedLocation,
            errorMessage: state.errorMessage,
            placeName: state.placeName,
          ),
        );
      }
    }
  }
}
