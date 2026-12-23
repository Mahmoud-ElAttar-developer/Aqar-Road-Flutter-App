import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:real_estate_app/core/theme/app_colors.dart';
import 'package:real_estate_app/core/theme/app_spacing.dart';
import 'package:real_estate_app/core/theme/app_text_styles.dart';
import 'package:real_estate_app/features/property/data/models/property_details_model.dart';
import 'package:real_estate_app/l10n/app_localizations.dart';

class PropertyLocationSection extends StatelessWidget {
  final PropertyDetailsModel property;

  const PropertyLocationSection({super.key, required this.property});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(
              Icons.location_on_outlined,
              color: AppColors.colorTextSecondary,
              size: 20.sp,
            ),
            SizedBox(width: AppSpacing.s8),
            Expanded(
              child: Text(
                property.address,
                style: AppTextStyles.cairoFont14SecondaryMediumW500(),
              ),
            ),
          ],
        ),
        SizedBox(height: AppSpacing.v4),
        GestureDetector(
          // TODO: open the map using property.latitude / longitude
          onTap: () {},
          child: Text(
            l10n.viewOnMap,
            style: AppTextStyles.cairoFont12DarkBlueHoverSemiBoldW600(),
          ),
        ),
      ],
    );
  }
}
