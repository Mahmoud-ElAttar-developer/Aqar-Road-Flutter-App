import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:real_estate_app/core/theme/app_colors.dart';
import 'package:real_estate_app/core/theme/app_spacing.dart';
import 'package:real_estate_app/core/widgets/custom_text_field.dart';
import 'package:real_estate_app/features/add_property/presentation/view_models/add_property_mock_data.dart';
import 'package:real_estate_app/features/add_property/presentation/widgets/custom_dropdown_field.dart';
import 'package:real_estate_app/features/add_property/presentation/widgets/custom_selectable_chips.dart';
import 'package:real_estate_app/features/edit_property/presentation/validators/edit_property_validator.dart';
import 'package:real_estate_app/features/edit_property/presentation/view_models/edit_basic_info/edit_basic_info_cubit.dart';
import 'package:real_estate_app/features/edit_property/presentation/view_models/edit_pricing/edit_pricing_cubit.dart';
import 'package:real_estate_app/features/edit_property/presentation/view_models/edit_pricing/edit_pricing_state.dart';
import 'package:real_estate_app/features/edit_property/presentation/view_models/edit_property/edit_property_cubit.dart';
import 'package:real_estate_app/features/edit_property/presentation/view_models/edit_property/edit_property_state.dart';
import 'package:real_estate_app/features/edit_property/presentation/widgets/edit_property_section_card.dart';
import 'package:real_estate_app/features/property/data/models/property_purpose.dart';
import 'package:real_estate_app/features/search/data/models/filter_option_model.dart';

class EditPricingSection extends StatefulWidget {
  const EditPricingSection({
    super.key,
    required this.expanded,
    required this.onToggle,
    required this.fieldKeys,
  });

  final bool expanded;
  final VoidCallback onToggle;
  final Map<EditPropertyField, GlobalKey> fieldKeys;

  @override
  State<EditPricingSection> createState() => _EditPricingSectionState();
}

class _EditPricingSectionState extends State<EditPricingSection> {
  late final TextEditingController _priceController;

  @override
  void initState() {
    super.initState();
    final price = context.read<EditPricingCubit>().state.price;
    _priceController = TextEditingController(
      text: price == null
          ? ''
          : (price % 1 == 0 ? price.toStringAsFixed(0) : price.toString()),
    );
  }

  @override
  void dispose() {
    _priceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<EditPricingCubit>();
    final purpose = context.select((EditBasicInfoCubit c) => c.state.purpose);
    final errors = context.select(
      (EditPropertyCubit c) => (
        price: c.state.validationErrors[EditPropertyField.price],
        currency: c.state.validationErrors[EditPropertyField.currency],
        rentPeriod: c.state.validationErrors[EditPropertyField.rentPeriod],
      ),
    );

    return EditPropertySectionCard(
      title: 'السعر',
      icon: Icons.payments_outlined,
      expanded: widget.expanded,
      onToggle: widget.onToggle,
      child: BlocBuilder<EditPricingCubit, EditPricingState>(
        buildWhen: (previous, current) =>
            previous.rentPeriod != current.rentPeriod ||
            previous.currency != current.currency ||
            previous.isNegotiable != current.isNegotiable ||
            previous.paymentOptions != current.paymentOptions,
        builder: (context, state) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomTextField(
                key: widget.fieldKeys[EditPropertyField.price],
                controller: _priceController,
                label: 'السعر',
                hint: '0',
                type: CustomTextFieldType.number,
                fillColor: AppColors.lightGoldHover,
                errorText: errors.price,
                onChanged: (value) => cubit.updatePrice(
                  double.tryParse(value.replaceAll(',', '')),
                ),
              ),
              SizedBox(height: AppSpacing.v16),
              EditFieldWithError(
                fieldKey: widget.fieldKeys[EditPropertyField.currency],
                error: errors.currency,
                child: CustomDropdownField<String>(
                  label: 'العملة',
                  hint: 'اختر العملة',
                  items: EditPropertyValidationRules.currencies,
                  labelOf: (value) => value,
                  value: state.currency,
                  fillColor: AppColors.lightGoldHover,
                  onChanged: cubit.selectCurrency,
                ),
              ),
              if (purpose == PropertyPurpose.rent) ...[
                SizedBox(height: AppSpacing.v16),
                EditFieldWithError(
                  fieldKey: widget.fieldKeys[EditPropertyField.rentPeriod],
                  error: errors.rentPeriod,
                  child: CustomSelectableChips<String>(
                    label: 'مدة الإيجار',
                    options: EditPropertyValidationRules.rentPeriods,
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
      ),
    );
  }
}
