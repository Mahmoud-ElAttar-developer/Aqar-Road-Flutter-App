import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:real_estate_app/core/theme/app_colors.dart';
import 'package:real_estate_app/core/theme/app_spacing.dart';
import 'package:real_estate_app/core/widgets/custom_text_field.dart';
import 'package:real_estate_app/features/add_property/presentation/view_models/add_property_mock_data.dart';
import 'package:real_estate_app/features/add_property/presentation/widgets/custom_dropdown_field.dart';
import 'package:real_estate_app/features/edit_property/presentation/validators/edit_property_validator.dart';
import 'package:real_estate_app/features/edit_property/presentation/view_models/edit_basic_info/edit_basic_info_cubit.dart';
import 'package:real_estate_app/features/edit_property/presentation/view_models/edit_details/edit_details_cubit.dart';
import 'package:real_estate_app/features/edit_property/presentation/view_models/edit_details/edit_details_state.dart';
import 'package:real_estate_app/features/edit_property/presentation/view_models/edit_property/edit_property_cubit.dart';
import 'package:real_estate_app/features/edit_property/presentation/view_models/edit_property/edit_property_state.dart';
import 'package:real_estate_app/features/edit_property/presentation/widgets/edit_property_section_card.dart';
import 'package:real_estate_app/features/search/data/models/filter_option_model.dart';

class EditDetailsSection extends StatefulWidget {
  const EditDetailsSection({
    super.key,
    required this.expanded,
    required this.onToggle,
    required this.fieldKeys,
  });

  final bool expanded;
  final VoidCallback onToggle;
  final Map<EditPropertyField, GlobalKey> fieldKeys;

  @override
  State<EditDetailsSection> createState() => _EditDetailsSectionState();
}

class _EditDetailsSectionState extends State<EditDetailsSection> {
  late final TextEditingController _areaController;
  late final TextEditingController _bedroomsController;
  late final TextEditingController _bathroomsController;
  late final TextEditingController _floorController;

  @override
  void initState() {
    super.initState();
    final state = context.read<EditDetailsCubit>().state;
    final area = state.areaSize;
    _areaController = TextEditingController(
      text: area == null
          ? ''
          : (area % 1 == 0 ? area.toStringAsFixed(0) : area.toString()),
    );
    _bedroomsController = TextEditingController(
      text: state.bedroomsCount?.toString() ?? '',
    );
    _bathroomsController = TextEditingController(
      text: state.bathroomsCount?.toString() ?? '',
    );
    _floorController = TextEditingController(
      text: state.floor?.toString() ?? '',
    );
  }

  @override
  void dispose() {
    _areaController.dispose();
    _bedroomsController.dispose();
    _bathroomsController.dispose();
    _floorController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<EditDetailsCubit>();
    final allowsRooms = context.select(
      (EditBasicInfoCubit c) => c.state.allowsRooms,
    );
    final errors = context.select(
      (EditPropertyCubit c) => (
        areaSize: c.state.validationErrors[EditPropertyField.areaSize],
        areaUnit: c.state.validationErrors[EditPropertyField.areaUnit],
        bedrooms: c.state.validationErrors[EditPropertyField.bedrooms],
        bathrooms: c.state.validationErrors[EditPropertyField.bathrooms],
      ),
    );

    return EditPropertySectionCard(
      title: 'تفاصيل العقار',
      icon: Icons.grid_view_outlined,
      expanded: widget.expanded,
      onToggle: widget.onToggle,
      child: BlocBuilder<EditDetailsCubit, EditDetailsState>(
        buildWhen: (previous, current) =>
            previous.areaUnit != current.areaUnit ||
            previous.finishing != current.finishing,
        builder: (context, state) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomTextField(
                key: widget.fieldKeys[EditPropertyField.areaSize],
                controller: _areaController,
                label: 'مساحة العقار',
                hint: '0',
                type: CustomTextFieldType.number,
                fillColor: AppColors.lightGoldHover,
                errorText: errors.areaSize,
                onChanged: (value) =>
                    cubit.updateAreaSize(double.tryParse(value)),
              ),
              SizedBox(height: AppSpacing.v16),
              EditFieldWithError(
                fieldKey: widget.fieldKeys[EditPropertyField.areaUnit],
                error: errors.areaUnit,
                child: CustomDropdownField<String>(
                  label: 'وحدة المساحة',
                  hint: 'اختر الوحدة',
                  items: EditPropertyValidationRules.areaUnits,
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
              if (allowsRooms) ...[
                Row(
                  children: [
                    Expanded(
                      child: CustomTextField(
                        key: widget.fieldKeys[EditPropertyField.bedrooms],
                        controller: _bedroomsController,
                        label: 'غرف النوم',
                        hint: '0',
                        type: CustomTextFieldType.number,
                        fillColor: AppColors.lightGoldHover,
                        errorText: errors.bedrooms,
                        onChanged: (value) =>
                            cubit.updateBedrooms(int.tryParse(value)),
                      ),
                    ),
                    SizedBox(width: AppSpacing.s12),
                    Expanded(
                      child: CustomTextField(
                        key: widget.fieldKeys[EditPropertyField.bathrooms],
                        controller: _bathroomsController,
                        label: 'الحمامات',
                        hint: '0',
                        type: CustomTextFieldType.number,
                        fillColor: AppColors.lightGoldHover,
                        errorText: errors.bathrooms,
                        onChanged: (value) =>
                            cubit.updateBathrooms(int.tryParse(value)),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: AppSpacing.v16),
              ],
              CustomTextField(
                controller: _floorController,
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
      ),
    );
  }
}
