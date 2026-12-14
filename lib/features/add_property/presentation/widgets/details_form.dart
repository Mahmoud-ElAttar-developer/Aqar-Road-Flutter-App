import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:real_estate_app/core/theme/app_colors.dart';
import 'package:real_estate_app/core/theme/app_spacing.dart';
import 'package:real_estate_app/core/theme/app_text_styles.dart';
import 'package:real_estate_app/core/validators/form_validators.dart';
import 'package:real_estate_app/core/widgets/custom_text_field.dart';
import 'package:real_estate_app/features/add_property/presentation/view_models/add_property_cubit.dart';
import 'package:real_estate_app/features/add_property/presentation/view_models/add_property_state.dart';
import 'package:real_estate_app/features/add_property/presentation/widgets/custom_dropdown_field.dart';
import 'package:real_estate_app/features/add_property/presentation/widgets/custom_field_label.dart';
import 'package:real_estate_app/features/add_property/presentation/widgets/custom_selectable_chips.dart';
import 'package:real_estate_app/features/search/data/models/filter_option_model.dart';

/// Fields of step 2: district, city, numbers, finishing and description.
class DetailsForm extends StatelessWidget {
  const DetailsForm({
    super.key,
    required this.areaController,
    required this.bedroomsController,
    required this.bathroomsController,
    required this.floorController,
    required this.descriptionController,
  });

  final TextEditingController areaController;
  final TextEditingController bedroomsController;
  final TextEditingController bathroomsController;
  final TextEditingController floorController;
  final TextEditingController descriptionController;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<AddPropertyCubit>();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // District (its options depend on the selected city).
        BlocBuilder<AddPropertyCubit, AddPropertyState>(
          buildWhen: (previous, current) =>
              previous.districts != current.districts ||
              previous.district != current.district,
          builder: (context, state) {
            return CustomDropdownField<FilterOptionModel>(
              label: 'الحي / المنطقة',
              hint: 'مثال القطامية',
              items: state.districts,
              labelOf: (district) => district.name,
              value: state.district,
              fillColor: AppColors.lightGoldHover,
              onChanged: cubit.selectDistrict,
              validator: (district) =>
                  FormValidators.validateRequired(district?.name),
            );
          },
        ),

        SizedBox(height: AppSpacing.v16),

        // City.
        BlocBuilder<AddPropertyCubit, AddPropertyState>(
          buildWhen: (previous, current) =>
              previous.options != current.options ||
              previous.city != current.city,
          builder: (context, state) {
            return CustomDropdownField<FilterOptionModel>(
              label: 'المدينة',
              hint: 'اختر المدينة',
              items: state.options?.cities ?? const <FilterOptionModel>[],
              labelOf: (city) => city.name,
              value: state.city,
              fillColor: AppColors.lightGoldHover,
              onChanged: cubit.selectCity,
              validator: (city) => FormValidators.validateRequired(city?.name),
            );
          },
        ),

        SizedBox(height: AppSpacing.v16),

        // Area, bedrooms, bathrooms and floor (floor is optional).
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: _NumberField(
                label: 'المساحة',
                controller: areaController,
                validator: FormValidators.validateRequired,
              ),
            ),
            SizedBox(width: AppSpacing.s8),
            Expanded(
              child: _NumberField(
                label: 'غرف النوم',
                controller: bedroomsController,
                validator: FormValidators.validateRequired,
              ),
            ),
            SizedBox(width: AppSpacing.s8),
            Expanded(
              child: _NumberField(
                label: 'الحمامات',
                controller: bathroomsController,
                validator: FormValidators.validateRequired,
              ),
            ),
            SizedBox(width: AppSpacing.s8),
            Expanded(
              child: _NumberField(label: 'الطابق', controller: floorController),
            ),
          ],
        ),

        SizedBox(height: AppSpacing.v24),

        // Finishing (optional).
        BlocBuilder<AddPropertyCubit, AddPropertyState>(
          buildWhen: (previous, current) =>
              previous.options != current.options ||
              previous.finishing != current.finishing,
          builder: (context, state) {
            return CustomSelectableChips<FilterOptionModel>(
              label: 'التشطيب',
              options:
                  state.options?.finishingTypes ?? const <FilterOptionModel>[],
              labelOf: (finishing) => finishing.name,
              selected: state.finishing,
              columns: 4,
              itemHeight: 43,
              spacing: AppSpacing.s8,
              horizontalPadding: AppSpacing.s4,
              onSelected: cubit.selectFinishing,
            );
          },
        ),

        SizedBox(height: AppSpacing.v24),

        // Description.
        const CustomFieldLabel(label: 'وصف العقار'),
        SizedBox(height: AppSpacing.v4),
        Text(
          'اكتب وصفا تفصيليا للعقار يساعد المشتري .....',
          style: AppTextStyles.cairoFont10SecondaryMediumW500(
            fontSize: 12,
            height: 1.4,
            color: AppColors.colorTextSecondary,
          ),
        ),
        SizedBox(height: AppSpacing.v8),
        CustomTextField(
          controller: descriptionController,
          minLines: 4,
          maxLines: 6,
          fillColor: AppColors.lightGoldHover,
          validator: FormValidators.validateRequired,
        ),
      ],
    );
  }
}

// Label with a small arrow (as in the Figma) above a centered number field.
class _NumberField extends StatelessWidget {
  const _NumberField({
    required this.label,
    required this.controller,
    this.validator,
  });

  final String label;
  final TextEditingController controller;
  final FormFieldValidator<String>? validator;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Shrinks the label if the column is too narrow for it.
        FittedBox(
          fit: BoxFit.scaleDown,
          alignment: AlignmentDirectional.centerStart,
          child: CustomFieldLabel(
            label: label,
            trailing: const Icon(
              Icons.keyboard_arrow_down,
              size: 16,
              color: AppColors.darkBlue,
            ),
          ),
        ),
        SizedBox(height: AppSpacing.v8),
        CustomTextField(
          controller: controller,
          type: CustomTextFieldType.number,
          textAlign: TextAlign.center,
          hint: '0',
          fillColor: AppColors.lightGoldHover,
          validator: validator,
        ),
      ],
    );
  }
}