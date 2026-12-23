import 'package:flutter/material.dart';
import 'package:real_estate_app/core/theme/app_spacing.dart';
import 'package:real_estate_app/features/appointments/presentation/widgets/akar_content_widget.dart';
import 'package:real_estate_app/l10n/app_localizations.dart';

class PropertyContentWidget extends StatelessWidget {
  final int bedroomCount;
  final int bathroomCount;
  final double area;

  const PropertyContentWidget({
    super.key,
    required this.bedroomCount,
    required this.bathroomCount,
    required this.area,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: AppSpacing.s16),
      child: Row(
        children: [
          Expanded(
            child: AkarContentWidget(
              svgIcon: 'assets/icons/Sleeping.svg',
              value: bedroomCount,
              title: l10n.bedroom,
            ),
          ),
          SizedBox(width: AppSpacing.s8),
          Expanded(
            child: AkarContentWidget(
              svgIcon: 'assets/icons/Bathtub.svg',
              value: bathroomCount,
              title: l10n.bathroom,
            ),
          ),
          SizedBox(width: AppSpacing.s8),
          Expanded(
            child: AkarContentWidget(
              svgIcon: 'assets/icons/Calipers.svg',
              value: area,
              title: l10n.area,
            ),
          ),
        ],
      ),
    );
  }
}
