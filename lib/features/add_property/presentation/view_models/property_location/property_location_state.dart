import 'package:latlong2/latlong.dart';

class PropertyLocationSelection {
  const PropertyLocationSelection({required this.point, this.placeName});

  final LatLng point;
  final String? placeName;
}

class PropertyLocationState {
  const PropertyLocationState({
    this.selectedLocation,
    this.isGettingLocation = false,
    this.errorMessage,
    this.placeName,
  });

  final LatLng? selectedLocation;
  final bool isGettingLocation;
  final String? errorMessage;
  final String? placeName;
}
