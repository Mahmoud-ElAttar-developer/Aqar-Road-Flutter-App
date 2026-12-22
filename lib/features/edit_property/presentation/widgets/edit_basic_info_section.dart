import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:real_estate_app/core/theme/app_colors.dart';
import 'package:real_estate_app/core/theme/app_spacing.dart';
import 'package:real_estate_app/core/widgets/custom_text_field.dart';
import 'package:real_estate_app/features/add_property/presentation/widgets/custom_selectable_chips.dart';
import 'package:real_estate_app/features/edit_property/presentation/view_models/edit_basic_info/edit_basic_info_cubit.dart';
import 'package:real_estate_app/features/edit_property/presentation/view_models/edit_basic_info/edit_basic_info_state.dart';
import 'package:real_estate_app/features/edit_property/presentation/view_models/edit_property/edit_property_cubit.dart';
import 'package:real_estate_app/features/edit_property/presentation/view_models/edit_property/edit_property_state.dart';
import 'package:real_estate_app/features/edit_property/presentation/widgets/edit_property_section_card.dart';
import 'package:real_estate_app/features/property/data/models/property_purpose.dart';
import 'package:real_estate_app/features/search/data/models/filter_option_model.dart';

class EditBasicInfoSection extends StatefulWidget {
  const EditBasicInfoSection({
    super.key,
    required this.expanded,
    required this.onToggle,
    required this.fieldKeys,
  });

  final bool expanded;
  final VoidCallback onToggle;
  final Map<EditPropertyField, GlobalKey> fieldKeys;

  @override
  State<EditBasicInfoSection> createState() => _EditBasicInfoSectionState();
}

class _EditBasicInfoSectionState extends State<EditBasicInfoSection> {
  static const _purposes = [PropertyPurpose.sale, PropertyPurpose.rent];

  late final TextEditingController _titleController;
  late final TextEditingController _descriptionController;

  @override
  void initState() {
    super.initState();
    final state = context.read<EditBasicInfoCubit>().state;
    _titleController = TextEditingController(text: state.title);
    _descriptionController = TextEditingController(text: state.description);
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<EditBasicInfoCubit>();
    final errors = context.select(
      (EditPropertyCubit c) => (
        title: c.state.validationErrors[EditPropertyField.title],
        description: c.state.validationErrors[EditPropertyField.description],
        propertyType: c.state.validationErrors[EditPropertyField.propertyType],
        purpose: c.state.validationErrors[EditPropertyField.purpose],
      ),
    );

    return EditPropertySectionCard(
      title: 'المعلومات الأساسية',
      icon: Icons.home_outlined,
      expanded: widget.expanded,
      onToggle: widget.onToggle,
      child: BlocBuilder<EditBasicInfoCubit, EditBasicInfoState>(
        buildWhen: (previous, current) =>
            previous.propertyType != current.propertyType ||
            previous.purpose != current.purpose ||
            previous.propertyTypeOptions != current.propertyTypeOptions,
        builder: (context, state) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomTextField(
                key: widget.fieldKeys[EditPropertyField.title],
                controller: _titleController,
                label: 'عنوان العقار',
                hint: 'أدخل عنوان العقار',
                fillColor: AppColors.lightGoldHover,
                errorText: errors.title,
                onChanged: cubit.updateTitle,
              ),
              SizedBox(height: AppSpacing.v16),
              CustomTextField(
                key: widget.fieldKeys[EditPropertyField.description],
                controller: _descriptionController,
                label: 'الوصف',
                hint: 'أدخل وصف العقار',
                fillColor: AppColors.lightGoldHover,
                maxLines: 4,
                minLines: 3,
                errorText: errors.description,
                onChanged: cubit.updateDescription,
              ),
              SizedBox(height: AppSpacing.v16),
              EditFieldWithError(
                fieldKey: widget.fieldKeys[EditPropertyField.propertyType],
                error: errors.propertyType,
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
              EditFieldWithError(
                fieldKey: widget.fieldKeys[EditPropertyField.purpose],
                error: errors.purpose,
                child: CustomSelectableChips<PropertyPurpose>(
                  label: 'الغرض',
                  options: _purposes,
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
      ),
    );
  }
}
