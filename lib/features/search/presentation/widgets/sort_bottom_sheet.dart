import 'package:flutter/material.dart';
import 'package:real_estate_app/core/theme/app_colors.dart';
import 'package:real_estate_app/core/theme/app_spacing.dart';
import 'package:real_estate_app/core/theme/app_text_styles.dart';
import 'package:real_estate_app/l10n/app_localizations.dart';

import '../../data/models/search_properties_query.dart';

class SortBottomSheet extends StatelessWidget {
  const SortBottomSheet({super.key, required this.currentSort});

  final SearchSortOption currentSort;

  static String labelOf(SearchSortOption option, AppLocalizations l10n) =>
      switch (option) {
        SearchSortOption.newest => l10n.sortNewest,
        SearchSortOption.oldest => l10n.sortOldest,
        SearchSortOption.priceLowToHigh => l10n.sortPriceLowToHigh,
        SearchSortOption.priceHighToLow => l10n.sortPriceHighToLow,
        SearchSortOption.areaSmallToLarge => l10n.sortAreaSmallToLarge,
        SearchSortOption.areaLargeToSmall => l10n.sortAreaLargeToSmall,
      };

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return SafeArea(
      top: false,
      child: SingleChildScrollView(
        padding: EdgeInsets.only(
          left: AppSpacing.s24,
          right: AppSpacing.s24,
          bottom: AppSpacing.v16,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.sortResultsBy,
              style: AppTextStyles.cairoFont16BlueBoldW700(),
            ),
            SizedBox(height: AppSpacing.v12),
            for (final option in SearchSortOption.values)
              _option(context, option, l10n),
          ],
        ),
      ),
    );
  }

  Widget _option(
    BuildContext context,
    SearchSortOption option,
    AppLocalizations l10n,
  ) {
    final selected = currentSort == option;
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Icon(
        selected ? Icons.radio_button_checked : Icons.radio_button_off,
        color: selected ? AppColors.normalGold : AppColors.darkGrey,
      ),
      title: Text(
        labelOf(option, l10n),
        style: selected
            ? AppTextStyles.cairoFont12DarkGoldHoverSemiBoldW600(fontSize: 14)
            : AppTextStyles.cairoFont14PrimaryRegularW400(),
      ),
      onTap: () => Navigator.pop(context, option),
    );
  }
}
