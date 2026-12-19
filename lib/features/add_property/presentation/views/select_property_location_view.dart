import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:geolocator/geolocator.dart';

import 'package:real_estate_app/core/theme/app_colors.dart';

class SelectPropertyLocationView extends StatefulWidget {
  final double? initialLatitude;
  final double? initialLongitude;

  const SelectPropertyLocationView({
    super.key,
    this.initialLatitude,
    this.initialLongitude,
  });

  @override
  State<SelectPropertyLocationView> createState() =>
      _SelectPropertyLocationViewState();
}

class _SelectPropertyLocationViewState
    extends State<SelectPropertyLocationView> {
  static const LatLng _defaultCenter = LatLng(30.0444, 31.2357);

  late final MapController _mapController;

  LatLng? _selectedLocation;
  bool _isGettingLocation = false;

  @override
  void initState() {
    super.initState();

    _mapController = MapController();

    if (widget.initialLatitude != null &&
        widget.initialLongitude != null) {
      _selectedLocation = LatLng(
        widget.initialLatitude!,
        widget.initialLongitude!,
      );
    }
  }

  Future<void> _getCurrentLocation() async {
    setState(() {
      _isGettingLocation = true;
    });

    try {
      final serviceEnabled =
          await Geolocator.isLocationServiceEnabled();

      if (!serviceEnabled) {
        _showMessage('من فضلك فعّلي خدمة الموقع على الجهاز');
        return;
      }

      LocationPermission permission =
          await Geolocator.checkPermission();

      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }

      if (permission == LocationPermission.denied) {
        _showMessage('لازم تسمحي للتطبيق باستخدام الموقع');
        return;
      }

      if (permission == LocationPermission.deniedForever) {
        _showMessage(
          'صلاحية الموقع مرفوضة نهائيًا. فعّليها من إعدادات التطبيق',
        );
        return;
      }

      final position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
        ),
      );

      if (!mounted) return;

      final location = LatLng(
        position.latitude,
        position.longitude,
      );

      setState(() {
        _selectedLocation = location;
      });

      _mapController.move(location, 16);
    } catch (e) {
      _showMessage('حصلت مشكلة أثناء تحديد الموقع');
    } finally {
      if (mounted) {
        setState(() {
          _isGettingLocation = false;
        });
      }
    }
  }

  void _showMessage(String message) {
    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
      ),
    );
  }

  void _confirmLocation() {
    if (_selectedLocation == null) {
      _showMessage('اختاري مكان العقار على الخريطة الأول');
      return;
    }

    Navigator.pop(context, _selectedLocation);
  }

  @override
  void dispose() {
    _mapController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final initialCenter = _selectedLocation ?? _defaultCenter;

    return Scaffold(
      appBar: AppBar(
        title: const Text('تحديد موقع العقار'),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: Stack(
              children: [
                FlutterMap(
                  mapController: _mapController,
                  options: MapOptions(
                    initialCenter: initialCenter,
                    initialZoom:
                        _selectedLocation == null ? 12 : 16,
                    onTap: (tapPosition, point) {
                      setState(() {
                        _selectedLocation = point;
                      });
                    },
                  ),
                  children: [
                    TileLayer(
                      urlTemplate:
                          'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                      userAgentPackageName: 'real_estate_app',
                    ),

                    if (_selectedLocation != null)
                      MarkerLayer(
                        markers: [
                          Marker(
                            point: _selectedLocation!,
                            width: 45,
                            height: 45,
                            child: const Icon(
                              Icons.location_pin,
                              color: Colors.red,
                              size: 45,
                            ),
                          ),
                        ],
                      ),

                    SimpleAttributionLayer(
                      alignment: Alignment.bottomRight,
                      builder: (context) {
                        return const Padding(
                          padding: EdgeInsets.all(6),
                          child: Text(
                            '© OpenStreetMap contributors',
                            style: TextStyle(
                              fontSize: 10,
                              backgroundColor: Colors.white,
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ),

                Positioned(
                  top: 16,
                  left: 16,
                  child: FloatingActionButton.small(
                    heroTag: 'current_location',
                    backgroundColor: Colors.white,
                    onPressed: _isGettingLocation
                        ? null
                        : _getCurrentLocation,
                    child: _isGettingLocation
                        ? const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                            ),
                          )
                        : Icon(
                            Icons.my_location,
                            color: AppColors.normalBlue,
                          ),
                  ),
                ),
              ],
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text(
                  'اضغطي على الخريطة لتحديد مكان العقار',
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 12),

                ElevatedButton(
                  onPressed: _confirmLocation,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.normalGold,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      vertical: 14,
                    ),
                  ),
                  child: const Text('تأكيد الموقع'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}