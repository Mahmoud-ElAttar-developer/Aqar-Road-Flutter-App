import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:latlong2/latlong.dart';

import 'package:real_estate_app/core/theme/app_colors.dart';
import 'package:real_estate_app/core/theme/app_spacing.dart';
import 'package:real_estate_app/core/theme/app_text_styles.dart';
import 'package:real_estate_app/core/validators/form_validators.dart';
import 'package:real_estate_app/core/widgets/custom_text_field.dart';
import 'package:real_estate_app/features/add_property/presentation/view_models/property_details/property_details_cubit.dart';
import 'package:real_estate_app/features/add_property/presentation/view_models/property_details/property_details_state.dart';
import 'package:real_estate_app/features/add_property/presentation/view_models/property_location/property_location_state.dart';
import 'package:real_estate_app/features/add_property/presentation/views/select_property_location_view.dart';
import 'package:real_estate_app/features/add_property/presentation/widgets/custom_dropdown_field.dart';
import 'package:real_estate_app/features/add_property/presentation/widgets/custom_field_label.dart';
import 'package:real_estate_app/features/add_property/presentation/widgets/custom_selectable_chips.dart';
import 'package:real_estate_app/features/search/data/models/filter_option_model.dart';

class DetailsForm extends StatelessWidget {
  const DetailsForm({
    super.key,
    required this.areaController,
    required this.bedroomsController,
    required this.bathroomsController,
    required this.floorController,
    required this.descriptionController,
    required this.addressController,
    required this.postalCodeController,
  });

  final TextEditingController areaController;
  final TextEditingController bedroomsController;
  final TextEditingController bathroomsController;
  final TextEditingController floorController;
  final TextEditingController descriptionController;
  final TextEditingController addressController;
  final TextEditingController postalCodeController;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<PropertyDetailsCubit>();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Country and governorate.
        BlocBuilder<PropertyDetailsCubit, PropertyDetailsState>(
          buildWhen: (previous, current) =>
              previous.country != current.country ||
              previous.governorate != current.governorate,
          builder: (context, state) {
            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: CustomDropdownField<String>(
                    label: 'الدولة',
                    hint: 'اختر الدولة',
                    items: const ['مصر'],
                    labelOf: (country) => country,
                    value: state.country,
                    fillColor: AppColors.lightGoldHover,
                    onChanged: cubit.selectCountry,
                    validator: (country) =>
                        FormValidators.validateRequired(country),
                  ),
                ),
                SizedBox(width: AppSpacing.s8),
                Expanded(
                  child: CustomDropdownField<FilterOptionModel>(
                    label: 'المحافظة',
                    hint: 'اختر المحافظة',
                    items: cubit.governorates,
                    labelOf: (governorate) => governorate.name,
                    value: state.governorate,
                    fillColor: AppColors.lightGoldHover,
                    onChanged: cubit.selectGovernorate,
                    validator: (governorate) =>
                        FormValidators.validateRequired(governorate?.name),
                  ),
                ),
              ],
            );
          },
        ),

        SizedBox(height: AppSpacing.v16),

        // City: enabled only after selecting a governorate.
        BlocBuilder<PropertyDetailsCubit, PropertyDetailsState>(
          buildWhen: (previous, current) =>
              previous.governorate != current.governorate ||
              previous.city != current.city,
          builder: (context, state) {
            return CustomDropdownField<FilterOptionModel>(
              label: 'المدينة',
              hint: state.governorate == null
                  ? 'اختر المحافظة أولًا'
                  : 'اختر المدينة',
              items: state.cities,
              labelOf: (city) => city.name,
              value: state.city,
              enabled: state.governorate != null,
              fillColor: AppColors.lightGoldHover,
              onChanged: cubit.selectCity,
              validator: (city) => FormValidators.validateRequired(city?.name),
            );
          },
        ),

        SizedBox(height: AppSpacing.v16),

        // District: optional, enabled only when districts are available.
        BlocBuilder<PropertyDetailsCubit, PropertyDetailsState>(
          buildWhen: (previous, current) =>
              previous.city != current.city ||
              previous.districts != current.districts ||
              previous.district != current.district,
          builder: (context, state) {
            return CustomDropdownField<FilterOptionModel>(
              label: 'الحي / المنطقة',
              hint: state.city == null
                  ? 'اختر المدينة أولًا'
                  : 'اختر الحي / المنطقة',
              items: state.districts,
              labelOf: (district) => district.name,
              value: state.district,
              enabled: state.city != null && state.districts.isNotEmpty,
              fillColor: AppColors.lightGoldHover,
              onChanged: cubit.selectDistrict,
            );
          },
        ),

        SizedBox(height: AppSpacing.v16),

        // Detailed property address.
        const CustomFieldLabel(label: 'العنوان بالتفصيل'),
        SizedBox(height: AppSpacing.v8),
        CustomTextField(
          controller: addressController,
          hint: 'أدخل العنوان بالتفصيل',
          fillColor: AppColors.lightGoldHover,
          validator: FormValidators.validateRequired,
        ),

        SizedBox(height: AppSpacing.v16),

        // Postal code.
        const CustomFieldLabel(label: 'الرمز البريدي'),
        SizedBox(height: AppSpacing.v8),
        CustomTextField(
          controller: postalCodeController,
          hint: 'أدخل الرمز البريدي',
          type: CustomTextFieldType.number,
          fillColor: AppColors.lightGoldHover,
          validator: FormValidators.validateEgyptianPostalCode,
        ),

        SizedBox(height: AppSpacing.v16),

        // Property location.
        const CustomFieldLabel(label: 'موقع العقار'),
        SizedBox(height: AppSpacing.v8),

        BlocBuilder<PropertyDetailsCubit, PropertyDetailsState>(
          buildWhen: (previous, current) =>
              previous.latitude != current.latitude ||
              previous.longitude != current.longitude,
          builder: (context, state) {
            final hasLocation =
                state.latitude != null && state.longitude != null;

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: () async {
                      final PropertyLocationSelection? selection =
                          await Navigator.push<PropertyLocationSelection>(
                            context,
                            MaterialPageRoute(
                              builder: (_) => SelectPropertyLocationView(
                                initialLatitude: state.latitude,
                                initialLongitude: state.longitude,
                              ),
                            ),
                          );

                      if (!context.mounted || selection == null) return;

                      cubit.saveLocation(
                        latitude: selection.point.latitude,
                        longitude: selection.point.longitude,
                        locationName: selection.placeName,
                      );
                    },
                    icon: Icon(
                      hasLocation
                          ? Icons.location_on
                          : Icons.location_on_outlined,
                    ),
                    label: Text(
                      hasLocation
                          ? 'تعديل موقع العقار'
                          : 'تحديد الموقع على الخريطة',
                    ),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.normalBlue,
                      side: BorderSide(color: AppColors.normalGold),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                  ),
                ),

                if (hasLocation) ...[
                  SizedBox(height: AppSpacing.v8),
                  Text(
                    'تم تحديد موقع العقار',
                    style: AppTextStyles.cairoFont10SecondaryMediumW500(
                      fontSize: 12,
                      height: 1.4,
                      color: AppColors.normalBlue,
                    ),
                  ),
                  SizedBox(height: AppSpacing.v4),
                  if (hasLocation) ...[
                    SizedBox(height: AppSpacing.v8),
                    Text(
                      state.locationName ?? 'جاري تحديد اسم المكان...',
                      style: AppTextStyles.cairoFont10SecondaryMediumW500(
                        fontSize: 12,
                        height: 1.4,
                        color: AppColors.normalBlue,
                      ),
                    ),
                  ],
                ],
              ],
            );
          },
        ),

        SizedBox(height: AppSpacing.v16),

        // Area, bedrooms, bathrooms and floor.
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: _NumberField(
                label: 'المساحة',
                controller: areaController,
                validator: FormValidators.validatePositiveNumber,
              ),
            ),
            SizedBox(width: AppSpacing.s8),
            Expanded(
              child: _NumberField(
                label: 'غرف النوم',
                controller: bedroomsController,
                validator: FormValidators.validatePositiveInteger,
              ),
            ),
            SizedBox(width: AppSpacing.s8),
            Expanded(
              child: _NumberField(
                label: 'الحمامات',
                controller: bathroomsController,
                validator: FormValidators.validatePositiveInteger,
              ),
            ),
            SizedBox(width: AppSpacing.s8),
            Expanded(
              child: _NumberField(
                label: 'الطابق',
                controller: floorController,
                validator: FormValidators.validateNonNegativeInteger,
              ),
            ),
          ],
        ),

        SizedBox(height: AppSpacing.v24),

        // Finishing.
        BlocBuilder<PropertyDetailsCubit, PropertyDetailsState>(
          buildWhen: (previous, current) =>
              previous.finishing != current.finishing,
          builder: (context, state) {
            return CustomSelectableChips<FilterOptionModel>(
              label: 'التشطيب',
              options: state.finishingTypes,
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
