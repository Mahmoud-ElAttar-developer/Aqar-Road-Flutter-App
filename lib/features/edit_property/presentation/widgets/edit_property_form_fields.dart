import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:real_estate_app/core/theme/app_colors.dart';
import 'package:real_estate_app/core/theme/app_spacing.dart';
import 'package:real_estate_app/core/widgets/custom_text_field.dart';
import 'package:real_estate_app/features/add_property/presentation/view_models/add_property_mock_data.dart';
import 'package:real_estate_app/features/add_property/presentation/widgets/custom_dropdown_field.dart';
import 'package:real_estate_app/features/add_property/presentation/widgets/custom_field_label.dart';
import 'package:real_estate_app/features/add_property/presentation/widgets/custom_selectable_chips.dart';
import 'package:real_estate_app/features/edit_property/presentation/view_models/edit_property/edit_property_cubit.dart';
import 'package:real_estate_app/features/edit_property/presentation/view_models/edit_property/edit_property_state.dart';
import 'package:real_estate_app/features/edit_property/presentation/widgets/edit_property_media_section.dart';
import 'package:real_estate_app/features/edit_property/presentation/validators/edit_property_validator.dart';
import 'package:real_estate_app/features/property/data/models/property_purpose.dart';
import 'package:real_estate_app/features/search/data/models/filter_option_model.dart';

class EditPropertyFormFields extends StatelessWidget {
  const EditPropertyFormFields({
    super.key,
    required this.section,
    required this.titleController,
    required this.descriptionController,
    required this.priceController,
    required this.areaController,
    required this.bedroomsController,
    required this.bathroomsController,
    required this.floorController,
    required this.neighborhoodController,
    required this.addressController,
    required this.postalCodeController,
    required this.videoLinkController,
    required this.fieldKeys,
  });

  final int section;
  final TextEditingController titleController;
  final TextEditingController descriptionController;
  final TextEditingController priceController;
  final TextEditingController areaController;
  final TextEditingController bedroomsController;
  final TextEditingController bathroomsController;
  final TextEditingController floorController;
  final TextEditingController neighborhoodController;
  final TextEditingController addressController;
  final TextEditingController postalCodeController;
  final TextEditingController videoLinkController;
  final Map<EditPropertyField, GlobalKey> fieldKeys;

  static const _purposes = [PropertyPurpose.sale, PropertyPurpose.rent];
  static const _rentPeriods = EditPropertyValidationRules.rentPeriods;
  static const _areaUnits = EditPropertyValidationRules.areaUnits;
  static const _currencies = EditPropertyValidationRules.currencies;

  @override
  Widget build(BuildContext context) {
    switch (section) {
      case 0:
        return _BasicInformationFields(
          titleController: titleController,
          descriptionController: descriptionController,
          validationErrors: context
              .read<EditPropertyCubit>()
              .state
              .validationErrors,
          fieldKeys: fieldKeys,
        );
      case 1:
        return _PriceFields(
          priceController: priceController,
          validationErrors: context
              .read<EditPropertyCubit>()
              .state
              .validationErrors,
          fieldKeys: fieldKeys,
        );
      case 2:
        return _PropertyDetailsFields(
          areaController: areaController,
          bedroomsController: bedroomsController,
          bathroomsController: bathroomsController,
          floorController: floorController,
          validationErrors: context
              .read<EditPropertyCubit>()
              .state
              .validationErrors,
          fieldKeys: fieldKeys,
        );
      case 3:
        return _LocationFields(
          neighborhoodController: neighborhoodController,
          addressController: addressController,
          postalCodeController: postalCodeController,
          validationErrors: context
              .read<EditPropertyCubit>()
              .state
              .validationErrors,
          fieldKeys: fieldKeys,
        );
      default:
        return EditPropertyMediaSection(
          videoLinkController: videoLinkController,
        );
    }
  }
}

Widget _withValidationError({
  required GlobalKey? key,
  required String? error,
  required Widget child,
}) {
  return KeyedSubtree(
    key: key,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        child,
        if (error != null) _FieldValidationError(message: error),
      ],
    ),
  );
}

class _FieldValidationError extends StatelessWidget {
  const _FieldValidationError({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsDirectional.only(
        start: AppSpacing.s12,
        top: AppSpacing.v4,
      ),
      child: Text(
        message,
        style: TextStyle(color: AppColors.redColor, fontSize: 12.sp),
      ),
    );
  }
}

class _BasicInformationFields extends StatelessWidget {
  const _BasicInformationFields({
    required this.titleController,
    required this.descriptionController,
    required this.validationErrors,
    required this.fieldKeys,
  });

  final TextEditingController titleController;
  final TextEditingController descriptionController;
  final Map<EditPropertyField, String> validationErrors;
  final Map<EditPropertyField, GlobalKey> fieldKeys;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<EditPropertyCubit>();
    return BlocBuilder<EditPropertyCubit, EditPropertyState>(
      buildWhen: (previous, current) =>
          previous.propertyType != current.propertyType ||
          previous.purpose != current.purpose ||
          previous.validationErrors != current.validationErrors,
      builder: (context, state) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomTextField(
              key: fieldKeys[EditPropertyField.title],
              controller: titleController,
              label: 'عنوان العقار',
              hint: 'أدخل عنوان العقار',
              fillColor: AppColors.lightGoldHover,
              errorText: validationErrors[EditPropertyField.title],
              onChanged: cubit.updateTitle,
            ),
            SizedBox(height: AppSpacing.v16),
            CustomTextField(
              key: fieldKeys[EditPropertyField.description],
              controller: descriptionController,
              label: 'الوصف',
              hint: 'أدخل وصف العقار',
              fillColor: AppColors.lightGoldHover,
              maxLines: 4,
              minLines: 3,
              errorText: validationErrors[EditPropertyField.description],
              onChanged: cubit.updateDescription,
            ),
            SizedBox(height: AppSpacing.v16),
            _withValidationError(
              key: fieldKeys[EditPropertyField.propertyType],
              error: validationErrors[EditPropertyField.propertyType],
              child: CustomSelectableChips<FilterOptionModel>(
                label: 'نوع العقار',
                options: state.propertyTypeOptions,
                labelOf: (option) => option.name,
                selected: state.propertyType,
                columns: 3,
                onSelected: cubit.selectPropertyType,
              ),
            ),
            SizedBox(height: AppSpacing.v16),
            _withValidationError(
              key: fieldKeys[EditPropertyField.purpose],
              error: validationErrors[EditPropertyField.purpose],
              child: CustomSelectableChips<PropertyPurpose>(
                label: 'الغرض',
                options: EditPropertyFormFields._purposes,
                labelOf: (purpose) =>
                    purpose == PropertyPurpose.rent ? 'إيجار' : 'بيع',
                selected: state.purpose,
                columns: 2,
                itemHeight: 58,
                onSelected: cubit.selectPurpose,
              ),
            ),
          ],
        );
      },
    );
  }
}

class _PriceFields extends StatelessWidget {
  const _PriceFields({
    required this.priceController,
    required this.validationErrors,
    required this.fieldKeys,
  });

  final TextEditingController priceController;
  final Map<EditPropertyField, String> validationErrors;
  final Map<EditPropertyField, GlobalKey> fieldKeys;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<EditPropertyCubit>();
    return BlocBuilder<EditPropertyCubit, EditPropertyState>(
      buildWhen: (previous, current) =>
          previous.purpose != current.purpose ||
          previous.rentPeriod != current.rentPeriod ||
          previous.currency != current.currency ||
          previous.isNegotiable != current.isNegotiable ||
          previous.paymentOptions != current.paymentOptions ||
          previous.validationErrors != current.validationErrors,
      builder: (context, state) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomTextField(
              key: fieldKeys[EditPropertyField.price],
              controller: priceController,
              label: 'السعر',
              hint: '0',
              type: CustomTextFieldType.number,
              fillColor: AppColors.lightGoldHover,
              errorText: validationErrors[EditPropertyField.price],
              onChanged: (value) =>
                  cubit.updatePrice(double.tryParse(value.replaceAll(',', ''))),
            ),
            SizedBox(height: AppSpacing.v16),
            _withValidationError(
              key: fieldKeys[EditPropertyField.currency],
              error: validationErrors[EditPropertyField.currency],
              child: CustomDropdownField<String>(
                label: 'العملة',
                hint: 'اختر العملة',
                items: EditPropertyFormFields._currencies,
                labelOf: (value) => value,
                value: state.currency,
                fillColor: AppColors.lightGoldHover,
                onChanged: cubit.selectCurrency,
              ),
            ),
            if (state.purpose == PropertyPurpose.rent) ...[
              SizedBox(height: AppSpacing.v16),
              _withValidationError(
                key: fieldKeys[EditPropertyField.rentPeriod],
                error: validationErrors[EditPropertyField.rentPeriod],
                child: CustomSelectableChips<String>(
                  label: 'مدة الإيجار',
                  options: EditPropertyFormFields._rentPeriods,
                  labelOf: (value) => switch (value) {
                    'Daily' => 'يومي',
                    'Monthly' => 'شهري',
                    'Yearly' => 'سنوي',
                    _ => value,
                  },
                  selected: state.rentPeriod,
                  columns: 3,
                  onSelected: cubit.selectRentPeriod,
                ),
              ),
            ],
            SizedBox(height: AppSpacing.v16),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              value: state.isNegotiable,
              onChanged: cubit.setNegotiable,
              title: const Text('قابل للتفاوض'),
            ),
            CustomSelectableChips<FilterOptionModel>(
              label: 'خيارات السداد',
              options: AddPropertyMockData.options.paymentOptions,
              labelOf: (option) => option.name,
              selectedItems: state.paymentOptions,
              columns: 3,
              onSelected: cubit.togglePaymentOption,
            ),
          ],
        );
      },
    );
  }
}

class _PropertyDetailsFields extends StatelessWidget {
  const _PropertyDetailsFields({
    required this.areaController,
    required this.bedroomsController,
    required this.bathroomsController,
    required this.floorController,
    required this.validationErrors,
    required this.fieldKeys,
  });

  final TextEditingController areaController;
  final TextEditingController bedroomsController;
  final TextEditingController bathroomsController;
  final TextEditingController floorController;
  final Map<EditPropertyField, String> validationErrors;
  final Map<EditPropertyField, GlobalKey> fieldKeys;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<EditPropertyCubit>();
    return BlocBuilder<EditPropertyCubit, EditPropertyState>(
      buildWhen: (previous, current) =>
          previous.areaUnit != current.areaUnit ||
          previous.finishing != current.finishing ||
          previous.validationErrors != current.validationErrors,
      builder: (context, state) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomTextField(
              key: fieldKeys[EditPropertyField.areaSize],
              controller: areaController,
              label: 'مساحة العقار',
              hint: '0',
              type: CustomTextFieldType.number,
              fillColor: AppColors.lightGoldHover,
              errorText: validationErrors[EditPropertyField.areaSize],
              onChanged: (value) =>
                  cubit.updateAreaSize(double.tryParse(value)),
            ),
            SizedBox(height: AppSpacing.v16),
            _withValidationError(
              key: fieldKeys[EditPropertyField.areaUnit],
              error: validationErrors[EditPropertyField.areaUnit],
              child: CustomDropdownField<String>(
                label: 'وحدة المساحة',
                hint: 'اختر الوحدة',
                items: EditPropertyFormFields._areaUnits,
                labelOf: (value) => switch (value) {
                  'SquareMeter' => 'متر مربع',
                  'SquareFoot' => 'قدم مربع',
                  'Hectare' => 'هكتار',
                  _ => value,
                },
                value: state.areaUnit,
                fillColor: AppColors.lightGoldHover,
                onChanged: cubit.selectAreaUnit,
              ),
            ),
            SizedBox(height: AppSpacing.v16),
            Row(
              children: [
                Expanded(
                  child: CustomTextField(
                    key: fieldKeys[EditPropertyField.bedrooms],
                    controller: bedroomsController,
                    label: 'غرف النوم',
                    hint: '0',
                    type: CustomTextFieldType.number,
                    fillColor: AppColors.lightGoldHover,
                    errorText: validationErrors[EditPropertyField.bedrooms],
                    onChanged: (value) =>
                        cubit.updateBedrooms(int.tryParse(value)),
                  ),
                ),
                SizedBox(width: AppSpacing.s12),
                Expanded(
                  child: CustomTextField(
                    key: fieldKeys[EditPropertyField.bathrooms],
                    controller: bathroomsController,
                    label: 'الحمامات',
                    hint: '0',
                    type: CustomTextFieldType.number,
                    fillColor: AppColors.lightGoldHover,
                    errorText: validationErrors[EditPropertyField.bathrooms],
                    onChanged: (value) =>
                        cubit.updateBathrooms(int.tryParse(value)),
                  ),
                ),
              ],
            ),
            SizedBox(height: AppSpacing.v16),
            CustomTextField(
              controller: floorController,
              label: 'الطابق',
              hint: '0',
              type: CustomTextFieldType.number,
              fillColor: AppColors.lightGoldHover,
              onChanged: (value) => cubit.updateFloor(int.tryParse(value)),
            ),
            SizedBox(height: AppSpacing.v16),
            CustomDropdownField<FilterOptionModel>(
              label: 'التشطيب',
              hint: 'اختر التشطيب',
              items: AddPropertyMockData.options.finishingTypes,
              labelOf: (option) => option.name,
              value: state.finishing,
              fillColor: AppColors.lightGoldHover,
              onChanged: cubit.selectFinishing,
            ),
          ],
        );
      },
    );
  }
}

class _LocationFields extends StatelessWidget {
  const _LocationFields({
    required this.neighborhoodController,
    required this.addressController,
    required this.postalCodeController,
    required this.validationErrors,
    required this.fieldKeys,
  });

  final TextEditingController neighborhoodController;
  final TextEditingController addressController;
  final TextEditingController postalCodeController;
  final Map<EditPropertyField, String> validationErrors;
  final Map<EditPropertyField, GlobalKey> fieldKeys;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<EditPropertyCubit>();
    return BlocBuilder<EditPropertyCubit, EditPropertyState>(
      buildWhen: (previous, current) =>
          previous.governorate != current.governorate ||
          previous.city != current.city ||
          previous.country != current.country ||
          previous.validationErrors != current.validationErrors,
      builder: (context, state) {
        final availableCities = state.governorate == null
            ? const <FilterOptionModel>[]
            : AddPropertyMockData.citiesOf(state.governorate!.id);
        final availableGovernorates = [
          ...AddPropertyMockData.governorates,
          if (state.governorate != null &&
              !AddPropertyMockData.governorates.contains(state.governorate))
            state.governorate!,
        ];
        final currentCity = state.city;
        final cities =
            currentCity != null && !availableCities.contains(currentCity)
            ? [currentCity, ...availableCities]
            : availableCities;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _withValidationError(
              key: fieldKeys[EditPropertyField.country],
              error: validationErrors[EditPropertyField.country],
              child: CustomDropdownField<String>(
                label: 'الدولة',
                hint: 'اختر الدولة',
                items: EditPropertyValidationRules.countries,
                labelOf: (value) => value,
                value: state.country,
                fillColor: AppColors.lightGoldHover,
                onChanged: cubit.selectCountry,
              ),
            ),
            SizedBox(height: AppSpacing.v16),
            _withValidationError(
              key: fieldKeys[EditPropertyField.governorate],
              error: validationErrors[EditPropertyField.governorate],
              child: CustomDropdownField<FilterOptionModel>(
                label: 'المحافظة',
                hint: 'اختر المحافظة',
                items: availableGovernorates,
                labelOf: (option) => option.name,
                value: state.governorate,
                fillColor: AppColors.lightGoldHover,
                onChanged: cubit.selectGovernorate,
              ),
            ),
            SizedBox(height: AppSpacing.v16),
            if (state.governorate == null)
              _ReadOnlyCityField(
                key: fieldKeys[EditPropertyField.city],
                cityName: currentCity?.name,
                error: validationErrors[EditPropertyField.city],
              )
            else
              _withValidationError(
                key: fieldKeys[EditPropertyField.city],
                error: validationErrors[EditPropertyField.city],
                child: CustomDropdownField<FilterOptionModel>(
                  label: 'المدينة',
                  hint: 'اختر المدينة',
                  items: cities,
                  labelOf: (option) => option.name,
                  value: currentCity,
                  fillColor: AppColors.lightGoldHover,
                  onChanged: cubit.selectCity,
                ),
              ),
            SizedBox(height: AppSpacing.v16),
            CustomTextField(
              controller: neighborhoodController,
              label: 'الحي / المنطقة',
              hint: 'أدخل الحي أو المنطقة',
              fillColor: AppColors.lightGoldHover,
              onChanged: cubit.updateNeighborhood,
            ),
            SizedBox(height: AppSpacing.v16),
            CustomTextField(
              key: fieldKeys[EditPropertyField.address],
              controller: addressController,
              label: 'العنوان بالتفصيل',
              hint: 'أدخل العنوان بالتفصيل',
              fillColor: AppColors.lightGoldHover,
              errorText: validationErrors[EditPropertyField.address],
              onChanged: cubit.updateAddress,
            ),
            SizedBox(height: AppSpacing.v16),
            CustomTextField(
              key: fieldKeys[EditPropertyField.postalCode],
              controller: postalCodeController,
              label: 'الرمز البريدي',
              hint: 'أدخل الرمز البريدي',
              type: CustomTextFieldType.number,
              fillColor: AppColors.lightGoldHover,
              errorText: validationErrors[EditPropertyField.postalCode],
              onChanged: cubit.updatePostalCode,
            ),
            SizedBox(height: AppSpacing.v16),
            const CustomFieldLabel(label: 'موقع العقار'),
            SizedBox(height: AppSpacing.v8),
            OutlinedButton.icon(
              onPressed: null,
              icon: const Icon(Icons.location_on_outlined),
              label: const Text('تحديد الموقع يتم تفعيله لاحقًا'),
            ),
          ],
        );
      },
    );
  }
}

class _ReadOnlyCityField extends StatelessWidget {
  const _ReadOnlyCityField({super.key, required this.cityName, this.error});

  final String? cityName;
  final String? error;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const CustomFieldLabel(label: 'المدينة'),
        SizedBox(height: AppSpacing.v8),
        InputDecorator(
          decoration: InputDecoration(
            filled: true,
            fillColor: AppColors.lightGrey,
            contentPadding: EdgeInsets.symmetric(
              horizontal: AppSpacing.s16,
              vertical: AppSpacing.v12,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.r),
              borderSide: BorderSide.none,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.r),
              borderSide: BorderSide.none,
            ),
          ),
          child: Text(
            cityName ?? 'اختر المحافظة أولًا',
            style: TextStyle(
              color: cityName == null
                  ? AppColors.colorTextSecondary
                  : AppColors.colorTextPrimary,
              fontSize: 14.sp,
            ),
          ),
        ),
      ],
    );
  }
}
