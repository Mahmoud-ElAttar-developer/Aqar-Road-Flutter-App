import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:real_estate_app/core/theme/app_colors.dart';
import 'package:real_estate_app/core/theme/app_spacing.dart';
import 'package:real_estate_app/core/theme/app_text_styles.dart';
import 'package:real_estate_app/features/property/data/models/property_details_model.dart';
import 'package:real_estate_app/l10n/app_localizations.dart';

class PropertyFeaturesRow extends StatelessWidget {
  final PropertyDetailsModel property;

  const PropertyFeaturesRow({super.key, required this.property});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    final areaUnit = switch (property.areaUnit.toLowerCase()) {
      'squaremeter' => 'm²',
      _ => property.areaUnit,
    };

    final features = [
      (Icons.bed_outlined, property.bedrooms?.toString() ?? '—', l10n.bedroom),
      (
        Icons.bathtub_outlined,
        property.bathrooms?.toString() ?? '—',
        l10n.bathroom,
      ),
      (
        Icons.directions_car_outlined,
        property.garages?.toString() ?? '—',
        l10n.garage,
      ),
      (
        Icons.square_foot,
        '${property.areaSize.toStringAsFixed(0)} $areaUnit',
        l10n.area,
      ),
    ];

    return Row(
      children: features.map((f) {
        return Expanded(
          child: Container(
            margin: EdgeInsets.symmetric(horizontal: AppSpacing.s4),
            padding: EdgeInsets.symmetric(vertical: AppSpacing.v12),
            decoration: BoxDecoration(
              color: AppColors.lightGoldHover,
              borderRadius: BorderRadius.circular(12.r),
              border: Border.all(color: AppColors.lightGoldActive),
            ),
            child: Column(
              children: [
                Icon(f.$1, color: AppColors.darkBlue, size: 26.sp),
                SizedBox(height: AppSpacing.v4),
                Text(
                  f.$2,
                  style: AppTextStyles.cairoFont12DarkBlueHoverSemiBoldW600(),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  f.$3,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                  style: AppTextStyles.cairoFont10SecondaryMediumW500(),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }
}
