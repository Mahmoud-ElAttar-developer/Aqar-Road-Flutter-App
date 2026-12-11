import 'package:flutter/material.dart';
import '../../../../../../core/theme/app_colors.dart';
import '../../../../../../core/theme/app_font_family.dart';


class FaqItem extends StatelessWidget {
  const FaqItem({super.key, required this.question});
  final String question;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.lightGrey.withValues(alpha: 0.4),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: const Color(0xffc4c7c7),
        ),
      ),
      child: ExpansionTile(
        minTileHeight: 0,
        dense: true,
        visualDensity: VisualDensity.standard,
        tilePadding: const EdgeInsets.all(12),
        childrenPadding: const EdgeInsets.only(
          right: 16,
          left: 16,
          bottom: 16,
        ),
        shape: const Border(),
        iconColor: AppColors.colorTextPrimary,
        collapsedIconColor: AppColors.colorTextPrimary,
        title: Text(
          question,
          style: const TextStyle(
            fontFamily: AppFontFamily.cairoMedium,
            fontSize: 12,
            color: AppColors.colorTextPrimary,
          ),
        ),
        expandedCrossAxisAlignment: CrossAxisAlignment.stretch,
        children: const [
          Text(
            'لسه مشتغلتش ',
            style: TextStyle(
              fontFamily: AppFontFamily.cairoRegular,
              fontSize: 12,
              color: AppColors.colorTextSecondary,
            ),
          ),
        ],
      ),
    );
  }
}