import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:real_estate_app/core/di/injection_container.dart';
import 'package:real_estate_app/features/add_property/presentation/view_models/property_location/property_location_cubit.dart';
import 'package:real_estate_app/features/add_property/presentation/view_models/property_location/property_location_state.dart';

import 'package:real_estate_app/core/theme/app_colors.dart';

import '../widgets/add_property_loading.dart';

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
  late final PropertyLocationCubit _cubit;

  @override
  void initState() {
    super.initState();

    _mapController = MapController();
    _cubit = getIt<PropertyLocationCubit>();
    if (widget.initialLatitude != null && widget.initialLongitude != null) {
      _cubit.selectLocation(
        LatLng(widget.initialLatitude!, widget.initialLongitude!),
      );
    }
  }

  Future<void> _getCurrentLocation() async {
    final point = await _cubit.getCurrentLocation();
    if (mounted && point != null) _mapController.move(point, 16);
  }

  void _showMessage(String message) {
    if (!mounted) return;

    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _confirmLocation() async {
    final selection = await _cubit.confirmLocation();

    if (!mounted || selection == null) return;

    Navigator.pop<PropertyLocationSelection>(context, selection);
  }

  @override
  void dispose() {
    _cubit.close();
    _mapController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<PropertyLocationCubit, PropertyLocationState>(
      bloc: _cubit,
      listenWhen: (before, after) =>
          after.errorMessage != null &&
          !(before.isGettingLocation && !after.isGettingLocation),
      listener: (_, state) => _showMessage(state.errorMessage!),
      builder: (context, state) {
        final selectedLocation = state.selectedLocation;
        final isGettingLocation = state.isGettingLocation;
        final initialCenter = selectedLocation ?? _defaultCenter;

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
                        initialZoom: selectedLocation == null ? 12 : 16,
                        onTap: (tapPosition, point) {
                          _cubit.selectLocation(point);
                        },
                      ),
                      children: [
                        TileLayer(
                          urlTemplate:
                              'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                          userAgentPackageName: 'real_estate_app',
                        ),
                        if (selectedLocation != null)
                          MarkerLayer(
                            markers: [
                              Marker(
                                point: selectedLocation,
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
                        onPressed: isGettingLocation
                            ? null
                            : _getCurrentLocation,
                        child: isGettingLocation
                            ? AddPropertyLoading(
                                color: AppColors.normalBlue,
                                size: 20.r,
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
                    Text(
                      state.placeName ?? 'اضغط على الخريطة لتحديد مكان العقار',
                      textAlign: TextAlign.center,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 12),
                    ElevatedButton(
                      onPressed: _confirmLocation,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.normalGold,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                      child: const Text('تأكيد الموقع'),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
