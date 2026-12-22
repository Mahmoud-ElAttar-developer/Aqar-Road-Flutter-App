import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:real_estate_app/core/theme/app_colors.dart';
import 'package:real_estate_app/core/theme/app_spacing.dart';
import 'package:real_estate_app/core/theme/app_text_styles.dart';

class SortBottomSheet extends StatelessWidget {
  final String currentSort;
  final ValueChanged<String> onSelectSort;

  const SortBottomSheet({
    super.key,
    required this.currentSort,
    required this.onSelectSort,
  });

  static const List<String> sortOptions = [
    'الأحدث إضافة',
    'السعر: من الأقل إلى الأعلى',
    'السعر: من الأعلى إلى الأقل',
    'المساحة: من الأكبر إلى الأصغر',
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.s24,
        vertical: AppSpacing.v16,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Center(
            child: Container(
              width: 40.w,
              height: 4.h,
              margin: EdgeInsets.only(bottom: AppSpacing.v16),
              decoration: BoxDecoration(
                color: AppColors.darkGrey,
                borderRadius: BorderRadius.circular(4.r),
              ),
            ),
          ),
          Text(
            'ترتيب النتائج حسب',
            style: AppTextStyles.cairoFont16BlueBoldW700(),
          ),
          SizedBox(height: AppSpacing.v12),
          ...sortOptions.map((option) {
            final isSelected = currentSort == option;
            return ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Icon(
                isSelected
                    ? Icons.radio_button_checked
                    : Icons.radio_button_off,
                color: isSelected ? AppColors.normalGold : AppColors.darkGrey,
              ),
              title: Text(
                option,
                textAlign: TextAlign.right,
                style: isSelected
                    ? AppTextStyles.cairoFont12DarkGoldHoverSemiBoldW600(
                        fontSize: 14,
                      )
                    : AppTextStyles.cairoFont14PrimaryRegularW400(),
              ),
              onTap: () {
                onSelectSort(option);
                Navigator.pop(context);
              },
            );
          }),
          SizedBox(height: AppSpacing.v12),
        ],
      ),
    );
  }
}
