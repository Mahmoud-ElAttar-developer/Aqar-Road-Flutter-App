import 'package:flutter/widgets.dart';
import 'package:real_estate_app/core/theme/app_spacing.dart';
import 'package:real_estate_app/features/appointments/presentation/widgets/akar_content_widget.dart';

class PropertyContentWidget extends StatelessWidget {
  final int bedroomCount;
  final int bathroomCount;
  final int garageCount;
  final int area;

  const new({
    super.key,
    required this.bedroomCount,
    required this.bathroomCount,
    required this.garageCount,
    required this.area,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsGeometry.symmetric(horizontal: AppSpacing.s16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          AkarContentWidget(
            svgIcon: 'assets/icons/Sleeping.svg',
            value: bedroomCount,
            title: 'غرفة نوم',
          ),
          AkarContentWidget(
            svgIcon: 'assets/icons/Bathtub.svg',
            value: bathroomCount,
            title: 'حمام',
          ),
          AkarContentWidget(
            svgIcon: 'assets/icons/Car.svg',
            value: garageCount,
            title: 'جراج',
          ),
          AkarContentWidget(
            svgIcon: 'assets/icons/Calipers.svg',
            value: area,
            title: 'المساحة',
          ),
        ],
      ),
    );
  }
}
