import 'package:flutter/material.dart';
import 'package:real_estate_app/core/theme/app_spacing.dart';
import 'package:real_estate_app/features/search/presentation/widgets/filter_dropdown.dart';
import 'package:real_estate_app/l10n/app_localizations.dart';

class FilterLocationSection extends StatelessWidget {
  final String? country;
  final String? stateValue;
  final String? city;
  final ValueChanged<String?> onCountryChanged;
  final ValueChanged<String?> onStateChanged;
  final ValueChanged<String?> onCityChanged;

  const FilterLocationSection({
    super.key,
    required this.country,
    required this.stateValue,
    required this.city,
    required this.onCountryChanged,
    required this.onStateChanged,
    required this.onCityChanged,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Column(
      spacing: AppSpacing.v12,
      children: [
        FilterDropdown(
          label: l10n.country,
          value: country,
          onChanged: onCountryChanged,
          options: {
            null: l10n.allCountries,
            'Egypt': l10n.countryEgypt,
            'Saudi Arabia': l10n.countrySaudiArabia,
          },
        ),
        FilterDropdown(
          label: l10n.stateGovernorate,
          value: stateValue,
          onChanged: onStateChanged,
          options: {
            null: l10n.allStates,
            'Cairo': l10n.cityCairo,
            'Giza': l10n.stateGiza,
            'Riyadh': l10n.cityRiyadh,
          },
        ),
        FilterDropdown(
          label: l10n.city,
          value: city,
          onChanged: onCityChanged,
          options: {
            null: l10n.allCities,
            'Cairo': l10n.cityCairo,
            'New Cairo': l10n.newCairo,
            'Nasr City': l10n.nasrCity,
            'Maadi': l10n.maadi,
            'Zamalek': l10n.cityZamalek,
            'Sheikh Zayed': l10n.sheikhZayed,
            'Sahel': l10n.citySahel,
            'Riyadh': l10n.cityRiyadh,
          },
        ),
      ],
    );
  }
}
