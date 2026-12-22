import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:real_estate_app/core/theme/app_colors.dart';
import 'package:real_estate_app/core/theme/app_spacing.dart';
import 'package:real_estate_app/core/theme/app_text_styles.dart';
import 'package:real_estate_app/features/property/data/models/property_details_model.dart';

class PropertyInfoSection extends StatelessWidget {
  final PropertyDetailsModel property;

  const PropertyInfoSection({super.key, required this.property});

  @override
  Widget build(BuildContext context) {
    final price = property.price
        .toStringAsFixed(0)
        .replaceAllMapped(RegExp(r'\B(?=(\d{3})+(?!\d))'), (m) => '.');
    final currency = property.currency == 'EGP' ? 'ج.م' : property.currency;
    final periodLabel = switch (property.rentPeriod?.toLowerCase()) {
      'daily' => 'يومياً',
      'monthly' => 'شهرياً',
      'yearly' => 'سنوياً',
      _ => property.rentPeriod,
    };

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                property.title,
                style: AppTextStyles.cairoFont16BlueBoldW700(),
              ),
            ),
            Icon(Icons.star, color: AppColors.normalGold, size: 18.sp),
            SizedBox(width: AppSpacing.s4),
            Text(
              '(${property.rating?.toStringAsFixed(1) ?? '—'})',
              style: AppTextStyles.cairoFont10SecondaryMediumW500(),
            ),
          ],
        ),
        SizedBox(height: AppSpacing.v8),
        Text(
          '$price $currency${periodLabel == null ? '' : ' / $periodLabel'}',
          style: AppTextStyles.cairoFont14PrimaryRegularW400(),
        ),
        SizedBox(height: AppSpacing.v16),
        Text('وصف العقار', style: AppTextStyles.cairoFont16BlueBoldW700()),
        SizedBox(height: AppSpacing.v8),
        Text(
          property.description,
          style: AppTextStyles.cairoFont14SecondaryMediumW500(),
        ),
      ],
    );
  }
}
