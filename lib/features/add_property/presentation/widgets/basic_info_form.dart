import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:real_estate_app/core/theme/app_colors.dart';
import 'package:real_estate_app/core/theme/app_spacing.dart';
import 'package:real_estate_app/core/theme/app_text_styles.dart';
import 'package:real_estate_app/core/validators/form_validators.dart';
import 'package:real_estate_app/core/widgets/custom_text_field.dart';
import 'package:real_estate_app/features/add_property/presentation/view_models/basic_info/basic_info_cubit.dart';
import 'package:real_estate_app/features/add_property/presentation/view_models/basic_info/basic_info_state.dart';
import 'package:real_estate_app/features/add_property/presentation/widgets/add_property_loading.dart';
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

  static const List<String> _rentPeriods = ['Daily', 'Monthly', 'Yearly'];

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
    final cubit = context.read<BasicInfoCubit>();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Ad title.
        CustomTextField(
          controller: titleController,
          label: 'عنوان الاعلان',
          hint: 'مثال:شقة فاخرة 3 غرف في مدينة نصر',
          fillColor: AppColors.lightGoldHover,
          textInputAction: TextInputAction.done,
          validator: FormValidators.validateRequired,
        ),

        SizedBox(height: AppSpacing.v24),

        // Property types from API.
        BlocBuilder<BasicInfoCubit, BasicInfoState>(
          buildWhen: (previous, current) =>
              previous.status != current.status ||
              previous.propertyTypes != current.propertyTypes ||
              previous.propertyType != current.propertyType,
          builder: (context, state) {
            switch (state.status) {
              case BasicInfoStatus.initial:
              case BasicInfoStatus.loading:
                return const _PropertyTypesLoading();

              case BasicInfoStatus.error:
                return _PropertyTypesError(
                  message:
                      state.errorMessage ??
                      'حدث خطأ أثناء تحميل أنواع العقارات',
                  onRetry: cubit.loadOptions,
                );

              case BasicInfoStatus.success:
                if (state.propertyTypes.isEmpty) {
                  return const _PropertyTypesEmpty();
                }

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomSelectableChips<FilterOptionModel>(
                      label: 'نوع العقار',
                      options: state.propertyTypes,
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
            }
          },
        ),

        SizedBox(height: AppSpacing.v24),

        // Property purpose and rent period.
        BlocBuilder<BasicInfoCubit, BasicInfoState>(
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
                  labelOf: (purpose) {
                    switch (purpose) {
                      case PropertyPurpose.sale:
                        return 'بيع';
                      case PropertyPurpose.rent:
                        return 'إيجار';
                      case PropertyPurpose.shared:
                        return 'مشاركة';
                      case PropertyPurpose.unknown:
                        return 'غير محدد';
                    }
                  },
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

/// Loading state while fetching property types.
class _PropertyTypesLoading extends StatelessWidget {
  const _PropertyTypesLoading();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('نوع العقار'),

        SizedBox(height: AppSpacing.v16),

        const Center(
          child: AddPropertyLoading(),
        ),

        SizedBox(height: AppSpacing.v16),

        const Center(child: Text('جاري تحميل أنواع العقارات...')),
      ],
    );
  }
}

/// Error state with retry button.
class _PropertyTypesError extends StatelessWidget {
  const _PropertyTypesError({required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('نوع العقار'),

        SizedBox(height: AppSpacing.v12),

        Text(
          message,
          style: const TextStyle(color: AppColors.redColor, fontSize: 12),
        ),

        SizedBox(height: AppSpacing.v8),

        OutlinedButton.icon(
          onPressed: onRetry,
          icon: const Icon(Icons.refresh),
          label: const Text('إعادة المحاولة'),
        ),
      ],
    );
  }
}

/// Empty state when API returns no property types.
class _PropertyTypesEmpty extends StatelessWidget {
  const _PropertyTypesEmpty();

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('نوع العقار'),

        SizedBox(height: 12),

        Text(
          'لا توجد أنواع عقارات متاحة حاليًا.',
          style: TextStyle(fontSize: 12),
        ),
      ],
    );
  }
}

/// Validation error displayed below selectable chips.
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
