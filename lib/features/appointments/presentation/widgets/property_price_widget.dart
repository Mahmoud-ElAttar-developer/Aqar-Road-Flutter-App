import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';
import 'package:real_estate_app/core/theme/app_colors.dart';
import 'package:real_estate_app/core/theme/app_spacing.dart';
import 'package:real_estate_app/core/theme/app_text_styles.dart';

class PropertyPriceWidget extends StatelessWidget {
  final double price;

  const new({super.key, required this.price});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsGeometry.symmetric(horizontal: AppSpacing.s16),
      child: Text(
        '${NumberFormat('#,##0', 'en').format(price).replaceAll(',', '.')} ج.م',
        style: AppTextStyles.cairoFont14TxtBtn1SemiBoldW600(
          fontSize: 16,
          height: 1.0,
          color: AppColors.colorTextPrimary,
        ),
      ),
    );
  }
}
