import 'package:flutter/material.dart';
import 'package:real_estate_app/features/add_property/presentation/widgets/custom_dropdown_field.dart';

class FilterDropdown extends StatelessWidget {
  const FilterDropdown({
    super.key,
    required this.label,
    required this.value,
    required this.options,
    required this.onChanged,
  });

  final String label;
  final String? value;
  final Map<String?, String> options;
  final ValueChanged<String?> onChanged;

  @override
  Widget build(BuildContext context) {
    // A non-null entry lets the shared dropdown select the "All" option.
    final items = options.entries.toList();
    return CustomDropdownField<MapEntry<String?, String>>(
      label: label,
      items: items,
      value: items.firstWhere(
        (item) => item.key == value,
        orElse: () => items.first,
      ),
      labelOf: (item) => item.value,
      onChanged: (item) => onChanged(item.key),
    );
  }
}
