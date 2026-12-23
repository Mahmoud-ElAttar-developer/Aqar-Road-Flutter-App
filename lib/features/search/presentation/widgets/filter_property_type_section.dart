import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:real_estate_app/core/theme/app_colors.dart';
import 'package:real_estate_app/core/theme/app_spacing.dart';
import 'package:real_estate_app/core/theme/app_text_styles.dart';
import 'package:real_estate_app/core/widgets/custom_loading_indicator.dart';
import 'package:real_estate_app/l10n/app_localizations.dart';

import '../view_models/property_types/property_types_cubit.dart';
import '../view_models/property_types/property_types_state.dart';
import 'filter_dropdown.dart';

class FilterPropertyTypeSection extends StatelessWidget {
  const FilterPropertyTypeSection({
    super.key,
    required this.selectedId,
    required this.onChanged,
  });

  final String? selectedId;
  final ValueChanged<String?> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final cubit = context.watch<PropertyTypesCubit>();
    final state = cubit.state;
    return switch (state.status) {
      PropertyTypesStatus.initial || PropertyTypesStatus.loading =>
        CustomLoadingIndicator(size: 18, strokeWidth: 2, label: l10n.loading),
      PropertyTypesStatus.authRequired => Container(
        width: double.infinity,
        padding: EdgeInsets.all(AppSpacing.s12),
        decoration: BoxDecoration(
          color: AppColors.lightGold,
          borderRadius: BorderRadius.circular(10.r),
        ),
        child: Text(
          l10n.propertyTypesSignInRequired,
          style: AppTextStyles.cairoFont12DarkGoldHoverSemiBoldW600(),
        ),
      ),
      PropertyTypesStatus.failure => Row(
        children: [
          Expanded(
            child: Text(
              l10n.propertyTypesLoadFailed,
              style: AppTextStyles.cairoFont10SecondaryMediumW500(fontSize: 12),
            ),
          ),
          TextButton(
            onPressed: cubit.loadPropertyTypes,
            child: Text(l10n.retry),
          ),
        ],
      ),
      PropertyTypesStatus.success => FilterDropdown(
        label: l10n.propertyType,
        value: selectedId,
        onChanged: onChanged,
        options: {
          null: l10n.allPropertyTypes,
          for (final item in state.items)
            item.id: item.localizedLabel(
              isArabic: l10n.localeName == 'ar',
              allLabel: l10n.allPropertyTypes,
            ),
        },
      ),
    };
  }
}
