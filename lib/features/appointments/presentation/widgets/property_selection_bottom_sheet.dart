import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:real_estate_app/features/appointments/data/models/appointment_property_list_model.dart';
import 'package:real_estate_app/features/appointments/presentation/widgets/property_list_tile.dart';

class PropertySelectionBottomSheet extends StatelessWidget {
  const PropertySelectionBottomSheet({super.key, required this.properties});

  final List<AppointmentPropertyListModel> properties;

  static Future<AppointmentPropertyListModel?> show(
    BuildContext context, {
    required List<AppointmentPropertyListModel> properties,
  }) {
    return showModalBottomSheet<AppointmentPropertyListModel>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
      ),
      builder: (_) => PropertySelectionBottomSheet(properties: properties),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SizedBox(
        height: MediaQuery.sizeOf(context).height * 0.75,
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'اختر العقار',
                    style: TextStyle(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.close),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView.separated(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                itemCount: properties.length,
                separatorBuilder: (_, __) => SizedBox(height: 10.h),
                itemBuilder: (context, index) {
                  final property = properties[index];

                  return PropertyListTile(
                    title: property.title,
                    price: '${property.price} ${property.currency}',
                    imageUrl: property.primaryImage,
                    onTap: () {
                      Navigator.pop(context, property);
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
