import 'package:latlong2/latlong.dart';

class PropertyLocationState {
  const PropertyLocationState({
    this.selectedLocation,
    this.isGettingLocation = false,
    this.errorMessage,
  });
  final LatLng? selectedLocation;
  final bool isGettingLocation;
  final String? errorMessage;
}
