import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:latlong2/latlong.dart';
import 'package:geolocator/geolocator.dart';

import 'property_location_state.dart';

class PropertyLocationCubit extends Cubit<PropertyLocationState> {
  PropertyLocationCubit() : super(const PropertyLocationState());

  void selectLocation(LatLng point) {
    emit(
      PropertyLocationState(
        selectedLocation: point,
        isGettingLocation: state.isGettingLocation,
      ),
    );
  }

  void _error(String message) {
    if (isClosed) return;
    emit(
      PropertyLocationState(
        selectedLocation: state.selectedLocation,
        errorMessage: message,
        isGettingLocation: state.isGettingLocation,
      ),
    );
  }

  LatLng? confirmLocation() {
    if (state.selectedLocation == null) {
      _error('اختاري مكان العقار على الخريطة الأول');
    }
    return state.selectedLocation;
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
        _error('من فضلك فعّلي خدمة الموقع على الجهاز');
        return null;
      }

      LocationPermission permission = await Geolocator.checkPermission();

      if (isClosed) return null;
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }

      if (isClosed) return null;
      if (permission == LocationPermission.denied) {
        _error('لازم تسمحي للتطبيق باستخدام الموقع');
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
          ),
        );
      }
    }
  }
}
