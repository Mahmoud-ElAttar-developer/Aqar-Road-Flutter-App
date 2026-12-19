
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:real_estate_app/core/theme/app_colors.dart';
import 'package:real_estate_app/core/theme/app_spacing.dart';
import 'package:real_estate_app/core/theme/app_text_styles.dart';
import 'package:real_estate_app/core/validators/form_validators.dart';
import 'package:real_estate_app/core/widgets/custom_text_field.dart';
import 'package:real_estate_app/features/add_property/data/models/property_purpose_label.dart';
import 'package:real_estate_app/features/add_property/presentation/view_models/add_property_cubit.dart';
import 'package:real_estate_app/features/add_property/presentation/view_models/add_property_state.dart';
import 'package:real_estate_app/features/add_property/presentation/widgets/custom_selectable_chips.dart';
import 'package:real_estate_app/features/property/data/models/property_purpose.dart';
import 'package:real_estate_app/features/search/data/models/filter_option_model.dart';

/// Fields of step 1: ad title, property type and purpose.
class BasicInfoForm extends StatelessWidget {
  const BasicInfoForm({
    super.key,
    required this.titleController,
    required this.showSelectionErrors,
  });

  final TextEditingController titleController;
  final bool showSelectionErrors;

  static final List<PropertyPurpose> _purposes = PropertyPurpose.values
      .where((purpose) => purpose != PropertyPurpose.unknown)
      .toList();

  static const List<String> _rentPeriods = [
    'Daily',
    'Monthly',
    'Yearly',
  ];

  static String _rentPeriodLabel(String period) {
    switch (period) {
      case 'Daily':
        return 'يومي';
      case 'Monthly':
        return 'شهري';
      case 'Yearly':
        return 'سنوي';
      default:
        return period;
    }
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<AddPropertyCubit>();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomTextField(
          controller: titleController,
          label: 'عنوان الاعلان',
          hint: 'مثال:شقة فاخرة 3 غرف في مدينة نصر',
          fillColor: AppColors.lightGoldHover,
          textInputAction: TextInputAction.done,
          validator: FormValidators.validateRequired,
        ),

        SizedBox(height: AppSpacing.v24),

        BlocBuilder<AddPropertyCubit, AddPropertyState>(
          buildWhen: (previous, current) =>
              previous.options != current.options ||
              previous.propertyType != current.propertyType,
          builder: (context, state) {
            final types =
                state.options?.propertyTypes ?? const <FilterOptionModel>[];

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomSelectableChips<FilterOptionModel>(
                  label: 'نوع العقار',
                  options: types,
                  labelOf: (type) => type.name,
                  selected: state.propertyType,
                  columns: 3,
                  itemHeight: 33,
                  onSelected: cubit.selectPropertyType,
                ),
                if (showSelectionErrors && state.propertyType == null)
                  const _SelectionError(message: 'اختر نوع العقار'),
              ],
            );
          },
        ),

        SizedBox(height: AppSpacing.v24),

        BlocBuilder<AddPropertyCubit, AddPropertyState>(
          buildWhen: (previous, current) =>
              previous.purpose != current.purpose ||
              previous.rentPeriod != current.rentPeriod,
          builder: (context, state) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomSelectableChips<PropertyPurpose>(
                  label: 'الغرض',
                  options: _purposes,
                  labelOf: (purpose) => purpose.label,
                  selected: state.purpose,
                  columns: 2,
                  itemHeight: 58,
                  onSelected: cubit.selectPurpose,
                ),

                if (showSelectionErrors && state.purpose == null)
                  const _SelectionError(message: 'اختر الغرض'),

                if (state.purpose == PropertyPurpose.rent) ...[
                  SizedBox(height: AppSpacing.v24),
                  CustomSelectableChips<String>(
                    label: 'مدة الإيجار',
                    options: _rentPeriods,
                    labelOf: _rentPeriodLabel,
                    selected: state.rentPeriod,
                    columns: 3,
                    itemHeight: 45,
                    onSelected: cubit.selectRentPeriod,
                  ),
                  if (showSelectionErrors && state.rentPeriod == null)
                    const _SelectionError(message: 'اختر مدة الإيجار'),
                ],
              ],
            );
          },
        ),
      ],
    );
  }
}

class _SelectionError extends StatelessWidget {
  const _SelectionError({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: AppSpacing.v8),
      child: Text(
        message,
        style: AppTextStyles.cairoFont10SecondaryMediumW500(
          fontSize: 12,
          height: 1.4,
          color: AppColors.redColor,
        ),
      ),
    );
  }
}
