import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:latlong2/latlong.dart';
import 'package:real_estate_app/core/theme/app_colors.dart';
import 'package:real_estate_app/core/theme/app_spacing.dart';
import 'package:real_estate_app/core/widgets/custom_text_field.dart';
import 'package:real_estate_app/features/add_property/presentation/view_models/add_property_mock_data.dart';
import 'package:real_estate_app/features/add_property/presentation/views/select_property_location_view.dart';
import 'package:real_estate_app/features/add_property/presentation/widgets/custom_dropdown_field.dart';
import 'package:real_estate_app/features/add_property/presentation/widgets/custom_field_label.dart';
import 'package:real_estate_app/features/edit_property/presentation/validators/edit_property_validator.dart';
import 'package:real_estate_app/features/edit_property/presentation/view_models/edit_location/edit_location_cubit.dart';
import 'package:real_estate_app/features/edit_property/presentation/view_models/edit_location/edit_location_state.dart';
import 'package:real_estate_app/features/edit_property/presentation/view_models/edit_property/edit_property_cubit.dart';
import 'package:real_estate_app/features/edit_property/presentation/view_models/edit_property/edit_property_state.dart';
import 'package:real_estate_app/features/edit_property/presentation/widgets/edit_property_section_card.dart';
import 'package:real_estate_app/features/search/data/models/filter_option_model.dart';

class EditLocationSection extends StatefulWidget {
  const EditLocationSection({
    super.key,
    required this.expanded,
    required this.onToggle,
    required this.fieldKeys,
  });

  final bool expanded;
  final VoidCallback onToggle;
  final Map<EditPropertyField, GlobalKey> fieldKeys;

  @override
  State<EditLocationSection> createState() => _EditLocationSectionState();
}

class _EditLocationSectionState extends State<EditLocationSection> {
  late final TextEditingController _neighborhoodController;
  late final TextEditingController _addressController;
  late final TextEditingController _postalCodeController;

  @override
  void initState() {
    super.initState();
    final state = context.read<EditLocationCubit>().state;
    _neighborhoodController = TextEditingController(
      text: state.neighborhood ?? '',
    );
    _addressController = TextEditingController(text: state.address);
    _postalCodeController = TextEditingController(text: state.postalCode);
  }

  @override
  void dispose() {
    _neighborhoodController.dispose();
    _addressController.dispose();
    _postalCodeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<EditLocationCubit>();
    final errors = context.select(
      (EditPropertyCubit c) => (
        country: c.state.validationErrors[EditPropertyField.country],
        governorate: c.state.validationErrors[EditPropertyField.governorate],
        city: c.state.validationErrors[EditPropertyField.city],
        address: c.state.validationErrors[EditPropertyField.address],
        postalCode: c.state.validationErrors[EditPropertyField.postalCode],
      ),
    );

    return EditPropertySectionCard(
      title: 'الموقع',
      icon: Icons.location_on_outlined,
      expanded: widget.expanded,
      onToggle: widget.onToggle,
      child: BlocBuilder<EditLocationCubit, EditLocationState>(
        buildWhen: (previous, current) =>
            previous.governorate != current.governorate ||
            previous.city != current.city ||
            previous.country != current.country ||
            previous.latitude != current.latitude ||
            previous.longitude != current.longitude,
        builder: (context, state) {
          final availableCountries = [
            ...EditPropertyValidationRules.countries,
            if (state.country.isNotEmpty &&
                !EditPropertyValidationRules.countries.contains(state.country))
              state.country,
          ];
          final availableGovernorates = [
            ...AddPropertyMockData.governorates,
            if (state.governorate != null &&
                !AddPropertyMockData.governorates.contains(state.governorate))
              state.governorate!,
          ];
          final availableCities = state.governorate == null
              ? const <FilterOptionModel>[]
              : AddPropertyMockData.citiesOf(state.governorate!.id);
          final cities =
              state.city != null && !availableCities.contains(state.city)
              ? [state.city!, ...availableCities]
              : availableCities;
          final hasCoords = state.latitude != null && state.longitude != null;

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              EditFieldWithError(
                fieldKey: widget.fieldKeys[EditPropertyField.country],
                error: errors.country,
                child: CustomDropdownField<String>(
                  label: 'الدولة',
                  hint: 'اختر الدولة',
                  items: availableCountries,
                  labelOf: (value) => value,
                  value: state.country,
                  fillColor: AppColors.lightGoldHover,
                  onChanged: cubit.selectCountry,
                ),
              ),
              SizedBox(height: AppSpacing.v16),
              EditFieldWithError(
                fieldKey: widget.fieldKeys[EditPropertyField.governorate],
                error: errors.governorate,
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
              EditFieldWithError(
                fieldKey: widget.fieldKeys[EditPropertyField.city],
                error: errors.city,
                child: CustomDropdownField<FilterOptionModel>(
                  label: 'المدينة',
                  hint: 'اختر المحافظة أولًا',
                  items: cities,
                  labelOf: (option) => option.name,
                  value: state.city,
                  enabled: state.governorate != null,
                  fillColor: AppColors.lightGoldHover,
                  disabledFillColor: AppColors.lightGrey,
                  onChanged: cubit.selectCity,
                ),
              ),
              SizedBox(height: AppSpacing.v16),
              CustomTextField(
                controller: _neighborhoodController,
                label: 'الحي / المنطقة',
                hint: 'أدخل الحي أو المنطقة',
                fillColor: AppColors.lightGoldHover,
                onChanged: cubit.updateNeighborhood,
              ),
              SizedBox(height: AppSpacing.v16),
              CustomTextField(
                key: widget.fieldKeys[EditPropertyField.address],
                controller: _addressController,
                label: 'العنوان بالتفصيل',
                hint: 'أدخل العنوان بالتفصيل',
                fillColor: AppColors.lightGoldHover,
                errorText: errors.address,
                onChanged: cubit.updateAddress,
              ),
              SizedBox(height: AppSpacing.v16),
              CustomTextField(
                key: widget.fieldKeys[EditPropertyField.postalCode],
                controller: _postalCodeController,
                label: 'الرمز البريدي',
                hint: 'أدخل الرمز البريدي',
                type: CustomTextFieldType.number,
                fillColor: AppColors.lightGoldHover,
                errorText: errors.postalCode,
                onChanged: cubit.updatePostalCode,
              ),
              SizedBox(height: AppSpacing.v16),
              const CustomFieldLabel(label: 'موقع العقار'),
              SizedBox(height: AppSpacing.v8),
              OutlinedButton.icon(
                onPressed: () async {
                  final location = await Navigator.push<LatLng>(
                    context,
                    MaterialPageRoute(
                      builder: (_) => SelectPropertyLocationView(
                        initialLatitude: state.latitude,
                        initialLongitude: state.longitude,
                      ),
                    ),
                  );
                  if (!context.mounted || location == null) return;
                  cubit.updateCoordinates(
                    latitude: location.latitude,
                    longitude: location.longitude,
                  );
                },
                icon: Icon(
                  hasCoords ? Icons.location_on : Icons.location_on_outlined,
                ),
                label: Text(
                  hasCoords
                      ? 'تعديل الموقع على الخريطة'
                      : 'تحديد الموقع على الخريطة',
                ),
              ),
              if (hasCoords) ...[
                SizedBox(height: AppSpacing.v8),
                Text(
                  'تم تحديد الموقع: ${state.latitude!.toStringAsFixed(6)}, ${state.longitude!.toStringAsFixed(6)}',
                  style: TextStyle(color: AppColors.normalBlue, fontSize: 12.sp),
                ),
              ],
            ],
          );
        },
      ),
    );
  }
}
