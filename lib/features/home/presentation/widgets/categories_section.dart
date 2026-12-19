import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:real_estate_app/core/theme/app_colors.dart';
import 'package:real_estate_app/core/theme/app_text_styles.dart';
import 'package:real_estate_app/features/home/data/models/property_category_model.dart';
import 'package:real_estate_app/features/home/presentation/view_models/home_cubit.dart';
import 'package:real_estate_app/features/home/presentation/view_models/home_state.dart';
import 'package:real_estate_app/l10n/app_localizations.dart';

class CategoriesSection extends StatelessWidget {
  final EdgeInsetsGeometry? padding;

  const CategoriesSection({super.key, this.padding});

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';

    return BlocBuilder<HomeCubit, HomeState>(
      builder: (context, state) {
        if (state.categories.isEmpty) {
          return const SizedBox.shrink();
        }

        return Padding(
          padding: padding ?? EdgeInsets.only(top: 16.h, bottom: 14.h),
          child: SizedBox(
            height: 44.h,
            child: Directionality(
              textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                physics: const BouncingScrollPhysics(),
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                itemCount: state.categories.length,
                separatorBuilder: (_, _) => SizedBox(width: 8.w),
                itemBuilder: (context, index) {
                  final category = state.categories[index];
                  final isSelected = category.id == state.selectedCategoryId;

                  return _CategoryChip(
                    category: category,
                    label: category.localizedLabel(
                      isArabic: isArabic,
                      allLabel: loc.allProperties,
                    ),
                    isSelected: isSelected,
                    onTap: () {
                      context.read<HomeCubit>().selectCategory(category.id);
                    },
                  );
                },
              ),
            ),
          ),
        );
      },
    );
  }
}

class _CategoryChip extends StatelessWidget {
  final PropertyCategoryModel category;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _CategoryChip({
    required this.category,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14.r),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
          decoration: BoxDecoration(
            color: isSelected ? AppColors.normalGold : AppColors.lightGold,
            borderRadius: BorderRadius.circular(14.r),
            border: Border.all(
              color: isSelected
                  ? AppColors.normalGold
                  : AppColors.normalGold.withValues(alpha: 0.45),
              width: 1.2.w,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                category.icon,
                size: 17.sp,
                color: isSelected ? Colors.white : AppColors.normalGold,
              ),
              SizedBox(width: 6.w),
              Text(
                label,
                style: AppTextStyles.cairoFont12DarkBlueHoverSemiBoldW600(
                  fontSize: 13,
                  color: isSelected ? Colors.white : AppColors.darkBlueHover,
                ),
              ),
              SizedBox(width: 6.w),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.h),
                decoration: BoxDecoration(
                  color: isSelected
                      ? Colors.white.withValues(alpha: 0.22)
                      : AppColors.normalGold.withValues(alpha: 0.16),
                  borderRadius: BorderRadius.circular(10.r),
                ),
                child: Text(
                  '${category.count}',
                  style: TextStyle(
                    fontSize: 11.sp,
                    fontWeight: FontWeight.w700,
                    color: isSelected ? Colors.white : AppColors.darkGoldHover,
                    height: 1.1,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
